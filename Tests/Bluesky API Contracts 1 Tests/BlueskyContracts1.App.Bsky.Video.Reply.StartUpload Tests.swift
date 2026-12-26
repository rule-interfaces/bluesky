import Bluesky_API
import Coder
import IETF_RFC_3339
import Testing

@Suite
struct `BlueskyContracts1.App.Bsky.Video.Reply.StartUpload Tests` {}

extension `BlueskyContracts1.App.Bsky.Video.Reply.StartUpload Tests` {
    @Test
    func `the parts of an upload lie end to end in the file`() {
        let end = Coder::Coder.Text("2026-12-09T17:56:40Z") { text throws(IETF.RFC.`3339`.DateTime.Error) in try IETF.RFC.`3339`.DateTime(text) }
        let parts = Bluesky.API.App.Bsky.Video.Reply.StartUpload(jobId: "u1", partSizeBytes: 4, partCount: 3, expiresAt: end)

        #expect(([1, 2, 3] as [Int64]).map { parts.offset(of: $0) } == [0, 4, 8])
        #expect(([1, 2, 3] as [Int64]).map { parts.length(of: $0, in: 10) } == [4, 4, 2])
    }
}
