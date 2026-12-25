import Bluesky_API
import Testing

extension Bluesky.API.App.Bsky.Video {
    @Suite
    struct Test {
        @Suite
        struct Unit {}
    }
}

extension Bluesky.API.App.Bsky.Video.Test.Unit {
    @Test
    func `the video service is its own web DID, at its own origin`() {
        #expect(Bluesky.API.App.Bsky.Video.audience == "did:web:video.bsky.app")
        #expect(Bluesky.API.App.Bsky.Video.origin.value == "https://video.bsky.app")
    }

    @Test
    func `the parts of an upload lie end to end in the file`() {
        let parts = Bluesky.API.App.Bsky.Video.Reply.StartUpload(jobId: "u1", partSizeBytes: 4, partCount: 3, expiresAt: moment)

        #expect(([1, 2, 3] as [Int64]).map { parts.offset(of: $0) } == [0, 4, 8])
        #expect(([1, 2, 3] as [Int64]).map { parts.length(of: $0, in: 10) } == [4, 4, 2])
    }

    @Test
    func `a blob reads from and writes to the JSON a record holds, and links to the CID it is made with`() throws {
        var bytes: [UInt8] = []
        try Bluesky.Blob.coder.serialize(blob, into: &bytes)
        let written = #"{"$type":"blob","ref":{"$link":"bafkreiinvented"},"mimeType":"video/mp4","size":4}"#

        #expect(String(decoding: bytes, as: UTF8.self) == written)
        #expect(try Bluesky.Blob.coder.parse(written) == blob)
        #expect(blob.link == "bafkreiinvented")
    }
}
