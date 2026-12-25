public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyRichtextFacet: Hashable, Sendable, JSON.Coded {
        public var index: Bluesky.AppBskyRichtextFacetByteSlice
        public var features: [Bluesky.AppBskyRichtextFacet.Features]

        public init(index: Bluesky.AppBskyRichtextFacetByteSlice, features: [Bluesky.AppBskyRichtextFacet.Features]) {
            self.index = index
            self.features = features
        }
    }
}

extension Bluesky.AppBskyRichtextFacet {
    public enum Features: Hashable, Sendable, JSON.Coded {
        indirect case appBskyRichtextFacetMention(Bluesky.AppBskyRichtextFacetMention)
        indirect case appBskyRichtextFacetLink(Bluesky.AppBskyRichtextFacetLink)
        indirect case appBskyRichtextFacetTag(Bluesky.AppBskyRichtextFacetTag)
        case other(JSON)
        public static var coder: Bluesky.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["$type"] == .string("app.bsky.richtext.facet#mention") {
                        return .appBskyRichtextFacetMention(try Bluesky.AppBskyRichtextFacetMention.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("app.bsky.richtext.facet#link") { return .appBskyRichtextFacetLink(try Bluesky.AppBskyRichtextFacetLink.coder.parse(json: json)) }
                    if json.isObject && json["$type"] == .string("app.bsky.richtext.facet#tag") { return .appBskyRichtextFacetTag(try Bluesky.AppBskyRichtextFacetTag.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .appBskyRichtextFacetMention(let value): try Bluesky.AppBskyRichtextFacetMention.coder.json(value)
                    case .appBskyRichtextFacetLink(let value): try Bluesky.AppBskyRichtextFacetLink.coder.json(value)
                    case .appBskyRichtextFacetTag(let value): try Bluesky.AppBskyRichtextFacetTag.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
