import Bluesky_API
import Coder
import IETF_RFC_5646
import JSON
import Testing

extension Bluesky.AppBskyFeedPost {
    @Suite
    struct Test {
        @Suite
        struct Unit {}
    }
}

extension Bluesky.AppBskyFeedPost.Test.Unit {
    @Test
    func `a post with a link and a video carries the facet over the link's bytes and the video embed`() throws {
        let text = "Café: https://lantern.example/a"
        let video = Bluesky.AppBskyEmbedVideo(
            video: blob,
            alt: "A lantern.",
            aspectRatio: .init(width: 1080, height: 1920)
        )
        let post = Bluesky.AppBskyFeedPost(
            text: text,
            createdAt: moment,
            facets: Bluesky.AppBskyRichtextFacet.links(in: text),
            embed: .appBskyEmbedVideo(video),
            langs: [language("nl")]
        )
        let expected =
            #"{"$type":"app.bsky.feed.post","text":"Café: https://lantern.example/a","createdAt":"2026-12-09T17:56:40Z","#
            + #""facets":[{"index":{"byteStart":7,"byteEnd":32},"features":[{"$type":"app.bsky.richtext.facet#link","uri":"https://lantern.example/a"}]}],"#
            + #""embed":{"$type":"app.bsky.embed.video","video":{"$type":"blob","ref":{"$link":"bafkreiinvented"},"mimeType":"video/mp4","size":4},"#
            + #""alt":"A lantern.","aspectRatio":{"width":1080,"height":1920}},"langs":["nl"]}"#
        var written: [UInt8] = []
        try JSON.coder.serialize(try post.record(), into: &written)

        #expect(String(decoding: written, as: UTF8.self) == expected)
        #expect(try Bluesky.AppBskyFeedPost.coder.parse(expected) == post)
    }

    @Test
    func `a post is past its limits after 300 graphemes, after 3000 bytes, and after 3 languages`() {
        func post(_ text: String, langs: [String] = []) -> Bluesky.AppBskyFeedPost {
            .init(text: text, createdAt: moment, langs: langs.map(language))
        }
        #expect(post(String(repeating: "a", count: 300)).isWithinLimits)
        #expect(!post(String(repeating: "a", count: 301)).isWithinLimits)
        #expect(!post(String(repeating: "👩‍👩‍👧‍👦", count: 121)).isWithinLimits)
        #expect(!post("a", langs: ["nl", "en", "de", "fr"]).isWithinLimits)
    }

    @Test
    func `a post's page is named by its account and its key`() {
        #expect(
            Bluesky.AppBskyFeedPost.address(of: key, by: "did:plc:invented")
                == "https://bsky.app/profile/did:plc:invented/post/\(key)"
        )
    }
}

private func language(_ tag: String) -> Coder::Coder.Text<IETF.RFC.`5646`.Tag> {
    .init(tag, read: IETF.RFC.`5646`.Tag.init)
}
