import Bluesky_API
import Testing

@Suite
struct `Bluesky.API.App.Bsky.Video.host Tests` {}

extension `Bluesky.API.App.Bsky.Video.host Tests` {
    @Test
    func `the video service is its own web DID, at its own origin`() {
        #expect(Bluesky.API.App.Bsky.Video.audience == "did:web:video.bsky.app")
        #expect(Bluesky.API.App.Bsky.Video.origin.value == "https://video.bsky.app")
    }
}
