import Bluesky_API
import Testing

@Suite
struct `Bluesky.Blob Tests` {}

extension `Bluesky.Blob Tests` {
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
