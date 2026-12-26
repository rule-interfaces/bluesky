import Bluesky_API
import Byte
import Coder
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import Standard_Library_Extensions_Test_Support
import Synchronization
import Testing

@Suite(.hang)
struct `Bluesky.API Tests` {}

extension `Bluesky.API Tests` {
    final class Wire: Sendable {
        // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
        let asked = Mutex<[HTTP.Router.Request]>([])
        let status: IETF.RFC.`9110`.Status
        let reply: String

        init(_ reply: String, status: IETF.RFC.`9110`.Status = .ok) {
            self.reply = reply
            self.status = status
        }

        var api: Bluesky.API {
            Bluesky.API(sending: { [self] request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(
                    status: status,
                    headers: [HTTP.Field(name: .contentType, value: .init(unchecked: "application/json"))],
                    content: bytes(reply)
                )
            })
        }

        var request: HTTP.Router.Request? { asked.withLock { $0.last } }
    }

    static let status = #"{"jobId":"j1","did":"did:plc:invented","state":"JOB_STATE_CREATED"}"#
}

extension `Bluesky.API Tests` {
    @Test
    func `a session is opened with the identifier and the password as JSON`() async throws {
        let wire = Wire(#"{"accessJwt":"access","refreshJwt":"refresh","handle":"lantern.example","did":"did:plc:invented"}"#)
        let session = try await wire.api.com.atproto.server.createSession(.init(identifier: "lantern.example", password: "abcd-efgh-ijkl-mnop"))

        #expect(wire.request?.method == .post)
        #expect(wire.request?.target.reference == "/xrpc/com.atproto.server.createSession")
        #expect(text(wire.request?.content) == #"{"identifier":"lantern.example","password":"abcd-efgh-ijkl-mnop"}"#)
        #expect(session.accessJwt == "access" && session.did == invented)
    }

    @Test
    func `a token is asked with its audience, its end and its method in the query`() async throws {
        let wire = Wire(#"{"token":"service"}"#)
        let token = try await wire.api.com.atproto.server.getServiceAuth(
            .init(aud: "did:web:pds.example", exp: 1_795_001_800, lxm: Bluesky.API.App.Bsky.Video.bound)
        )

        #expect(wire.request?.method == .get)
        #expect(
            wire.request?.target.reference
                == "/xrpc/com.atproto.server.getServiceAuth?aud=did:web:pds.example&exp=1795001800&lxm=com.atproto.repo.uploadBlob"
        )
        #expect(token.token == "service")
    }

    @Test
    func `a post is created at its key with its record, which names its type`() async throws {
        let wire = Wire(#"{"uri":"at://did:plc:invented/app.bsky.feed.post/k","cid":"bafyinvented"}"#)
        let post = Bluesky.AppBskyFeedPost(text: "A lantern.", createdAt: moment)
        _ = try await wire.api.com.atproto.repo.createRecord(
            .init(repo: account, collection: Bluesky.AppBskyFeedPost.collection, record: try post.record(), rkey: recordKey)
        )

        #expect(wire.request?.method == .post)
        #expect(wire.request?.target.reference == "/xrpc/com.atproto.repo.createRecord")
        #expect(
            text(wire.request?.content)
                == #"{"repo":"did:plc:invented","collection":"app.bsky.feed.post","#
                + #""record":{"$type":"app.bsky.feed.post","text":"A lantern.","createdAt":"2026-12-09T17:56:40Z"},"rkey":"\#(key)"}"#
        )
    }

    @Test
    func `a record is found by its repository, collection and key in the query`() async throws {
        let wire = Wire(#"{"uri":"at://did:plc:invented/app.bsky.feed.post/k","cid":"bafyinvented","value":{}}"#)
        _ = try await wire.api.com.atproto.repo.getRecord(
            .init(repo: account, collection: Bluesky.AppBskyFeedPost.collection, rkey: recordKey)
        )

        #expect(wire.request?.method == .get)
        #expect(
            wire.request?.target.reference
                == "/xrpc/com.atproto.repo.getRecord?repo=did:plc:invented&collection=app.bsky.feed.post&rkey=\(key)"
        )
    }

    @Test
    func `a whole video goes as mp4 with the account and its name in the query`() async throws {
        let wire = Wire(#"{"jobStatus":\#(Self.status)}"#)
        _ = try await wire.api.app.bsky.video.uploadVideo(.init(did: invented, name: "film.mp4"), [1, 2, 3].map(Byte.init(bitPattern:)))

        #expect(wire.request?.method == .post)
        #expect(wire.request?.target.reference == "/xrpc/app.bsky.video.uploadVideo?did=did:plc:invented&name=film.mp4")
        #expect(wire.request?.headers[.contentType].first?.text == "video/mp4")
        #expect(wire.request?.content == [1, 2, 3].map(Byte.init(bitPattern:)))
    }

    @Test
    func `an upload in parts starts with the file as JSON and sends each part as octets`() async throws {
        let started = Wire(#"{"jobId":"u1","partSizeBytes":2,"partCount":2,"expiresAt":"2026-12-09T18:30:00Z"}"#)
        _ = try await started.api.app.bsky.video.startUpload(
            .init(sizeBytes: 4, mimeType: Bluesky.API.App.Bsky.Video.type, name: "film.mp4", width: 1080, height: 1920)
        )
        #expect(started.request?.target.reference == "/xrpc/app.bsky.video.startUpload")
        #expect(text(started.request?.content) == #"{"sizeBytes":4,"mimeType":"video/mp4","name":"film.mp4","width":1080,"height":1920}"#)

        let sent = Wire(#"{"partNumber":2,"sizeBytes":2}"#)
        _ = try await sent.api.app.bsky.video.uploadPart(.init(jobId: "u1", partNumber: 2), [3, 4].map(Byte.init(bitPattern:)))
        #expect(sent.request?.method == .post)
        #expect(sent.request?.target.reference == "/xrpc/app.bsky.video.uploadPart?jobId=u1&partNumber=2")
        #expect(sent.request?.headers[.contentType].first?.text == "application/octet-stream")
    }

    @Test
    func `an upload is finished and aborted by its id, and a job is asked by its id`() async throws {
        let finished = Wire(#"{"completedJobId":"j1","jobStatus":\#(Self.status)}"#)
        _ = try await finished.api.app.bsky.video.finishUpload(.init(jobId: "u1"))
        #expect(finished.request?.target.reference == "/xrpc/app.bsky.video.finishUpload")
        #expect(text(finished.request?.content) == #"{"jobId":"u1"}"#)

        let aborted = Wire(#"{"state":"aborted"}"#)
        _ = try await aborted.api.app.bsky.video.abortUpload(.init(jobId: "u1"))
        #expect(aborted.request?.target.reference == "/xrpc/app.bsky.video.abortUpload")

        let asked = Wire(
            #"{"jobStatus":{"jobId":"j1","did":"did:plc:invented","state":"JOB_STATE_COMPLETED","#
                + #""blob":{"$type":"blob","ref":{"$link":"bafkreiinvented"},"mimeType":"video/mp4","size":4}}}"#
        )
        let status = try await asked.api.app.bsky.video.getJobStatus(.init(jobId: "j1")).jobStatus
        #expect(asked.request?.target.reference == "/xrpc/app.bsky.video.getJobStatus?jobId=j1")
        #expect(status.blob == blob && status.state.rawValue == "JOB_STATE_COMPLETED")
    }

    @Test
    func `the limits read, and a refusal keeps what the server said and its status`() async throws {
        let wire = Wire(#"{"canUpload":true,"remainingDailyVideos":25}"#)
        let limits = try await wire.api.app.bsky.video.getUploadLimits()
        #expect(wire.request?.target.reference == "/xrpc/app.bsky.video.getUploadLimits")
        #expect(limits.canUpload && limits.remainingDailyVideos == 25)

        let refused = Wire(#"{"error":"RecordNotFound","message":"Could not locate record"}"#, status: .badRequest)
        await #expect(
            throws: Bluesky.Failure.refused(
                Bluesky.Error(error: Bluesky.Error.recordNotFound, message: "Could not locate record"),
                .badRequest
            )
        ) {
            try await refused.api.com.atproto.repo.getRecord(.init(repo: account, collection: Bluesky.AppBskyFeedPost.collection, rkey: recordKey))
        }
        await #expect(throws: Bluesky.Failure.refused(Bluesky.Error(), .badGateway)) {
            try await Wire("down", status: .badGateway).api.app.bsky.video.getUploadLimits()
        }
    }

    @Test
    func `a request that did not reach the server or whose answer is unreadable says which`() {
        struct Offline: Swift.Error {}
        #expect(Bluesky.Failure.unreachable(Offline()) == .unreachable)
        #expect(Bluesky.Failure.unreadable(.malformed) == .unreadable)
    }
}

extension `Bluesky.API Tests` {
    @Test
    func `a blob reads from and writes to the JSON a record holds, and links to the CID it is made with`() throws {
        var bytes: [UInt8] = []
        try Bluesky.Blob.coder.serialize(blob, into: &bytes)
        let written = #"{"$type":"blob","ref":{"$link":"bafkreiinvented"},"mimeType":"video/mp4","size":4}"#

        #expect(String(decoding: bytes, as: UTF8.self) == written)
        #expect(try Bluesky.Blob.coder.parse(written) == blob)
        #expect(blob.ref.link.text == "bafkreiinvented")
    }
}
