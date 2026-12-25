#if HTTPClient
    import Bluesky_API
    import Bluesky_API_HTTP_Client
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_9110
    import Synchronization
    import Testing

    extension Bluesky.API.Com.Atproto.Server.Reply.CreateSession {
        @Suite
        struct Client {
            @Suite
            struct Integration {}
        }
    }

    extension Bluesky.API.Com.Atproto.Server.Reply.CreateSession.Client.Integration {
        @Test(.timeLimit(.minutes(1)))
        func `a session opens at the entry, the account's calls go to its own server with the access token, and the video's to the service with its token`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                let address = request.target.reference ?? ""
                let reply =
                    if address.hasSuffix("createSession") {
                        ##"{"accessJwt":"access","refreshJwt":"refresh","handle":"h.example","did":"did:plc:invented","didDoc":{"service":[{"id":"#atproto_pds","serviceEndpoint":"https://pds.example"}]}}"##
                    } else if address.contains("getServiceAuth") {
                        #"{"token":"service"}"#
                    } else {
                        #"{"canUpload":true}"#
                    }
                return HTTP.Router.Response(
                    status: .ok,
                    headers: [HTTP.Field(name: .contentType, value: .init(unchecked: "application/json"))],
                    content: bytes(reply)
                )
            }
            let session = try await Bluesky.API(over: Bluesky.client(over: network))
                .com.atproto.server.createSession(.init(identifier: "invented.example", password: "secret"))
            let account = Bluesky.API(over: try Bluesky.client(session: session, over: network))
            let audience = try #require(session.audience)
            let token = try await account.com.atproto.server.getServiceAuth(.init(aud: audience, lxm: Bluesky.API.App.Bsky.Video.bound))
            let service = Bluesky.API(over: try Bluesky.client(video: token, over: network))
            _ = try await service.app.bsky.video.getUploadLimits()
            _ = try await Bluesky.API(over: Bluesky.client(video: network)).app.bsky.video.getUploadLimits()

            let requests = asked.withLock { $0 }
            #expect(
                requests.map { $0.target.reference ?? "" } == [
                    "https://bsky.social/xrpc/com.atproto.server.createSession",
                    "https://pds.example/xrpc/com.atproto.server.getServiceAuth?aud=did:web:pds.example&lxm=com.atproto.repo.uploadBlob",
                    "https://video.bsky.app/xrpc/app.bsky.video.getUploadLimits",
                    "https://video.bsky.app/xrpc/app.bsky.video.getUploadLimits",
                ]
            )
            #expect(requests.map { $0.headers[.authorization].first?.text } == [nil, "Bearer access", "Bearer service", nil])
        }
    }
#endif
