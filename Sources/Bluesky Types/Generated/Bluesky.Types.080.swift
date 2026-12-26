public import Bluesky
public import Bluesky_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsMessageInput: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var facets: [Bluesky.AppBskyRichtextFacet]?
        public var embed: Bluesky.ChatBskyConvoDefsMessageInput.Embed?
        @Named("replyTo")
        public var replyTo: Bluesky.ChatBskyConvoDefsReplyRef?

        public init(text: String, facets: [Bluesky.AppBskyRichtextFacet]? = nil, embed: Bluesky.ChatBskyConvoDefsMessageInput.Embed? = nil, replyTo: Bluesky.ChatBskyConvoDefsReplyRef? = nil) {
            self.text = text
            self.facets = facets
            self.embed = embed
            self.replyTo = replyTo
        }
    }
}

extension Bluesky.ChatBskyConvoDefsMessageInput.Embed {
    public static var coder: Bluesky.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["$type"] == .string("app.bsky.embed.record") { return .appBskyEmbedRecordMember(try Bluesky.AppBskyEmbedRecordMember.coder.parse(json: json)) }
                if json.isObject && json["$type"] == .string("chat.bsky.embed.joinLink") { return .chatBskyEmbedJoinLink(try Bluesky.ChatBskyEmbedJoinLink.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .appBskyEmbedRecordMember(let value): try Bluesky.AppBskyEmbedRecordMember.coder.json(value)
                case .chatBskyEmbedJoinLink(let value): try Bluesky.ChatBskyEmbedJoinLink.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Bluesky.ChatBskyConvoDefsMessageInput {
    public enum Embed: Hashable, Sendable, JSON.Coded {
        indirect case appBskyEmbedRecordMember(Bluesky.AppBskyEmbedRecordMember)
        indirect case chatBskyEmbedJoinLink(Bluesky.ChatBskyEmbedJoinLink)
        case other(JSON)
    }
}
