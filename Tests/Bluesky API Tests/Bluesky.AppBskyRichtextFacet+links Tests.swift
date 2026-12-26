import Bluesky_API
import Coder
import IETF_RFC_3986
import Testing

extension Bluesky.AppBskyRichtextFacet {
    @Suite
    struct Test {
        @Suite
        struct Unit {}
    }
}

extension Bluesky.AppBskyRichtextFacet.Test.Unit {
    @Test
    func `every address in a text gets a link facet over its own bytes, without the marks that close a sentence`() {
        func links(_ text: String) -> [String] {
            Bluesky.AppBskyRichtextFacet.links(in: text).map { facet in
                let bytes = Array(text.utf8)[Int(facet.index.byteStart)..<Int(facet.index.byteEnd)]
                let link = String(decoding: bytes, as: UTF8.self)
                #expect(facet.features == [.appBskyRichtextFacetLink(.init(uri: Coder::Coder.Text(link, read: IETF.RFC.`3986`.URI.init)))])
                return link
            }
        }
        #expect(links("Lees het hier: https://lantern.example/a?b=1.") == ["https://lantern.example/a?b=1"])
        #expect(links("Café ☕ https://lantern.example/é, en http://two.example!") == ["https://lantern.example/é", "http://two.example"])
        #expect(Bluesky.AppBskyRichtextFacet.links(in: "Café ☕ https://a.example").first?.index.byteStart == 10)
        #expect(
            links("(zie https://lantern.example/wiki_(law)) en (https://lantern.example)")
                == ["https://lantern.example/wiki_(law)", "https://lantern.example"]
        )
        #expect(links("geen link: https:// of xhttps://a.example of lantern.example") == [])
        #expect(links("https://a.example\nhttps://b.example") == ["https://a.example", "https://b.example"])
    }
}
