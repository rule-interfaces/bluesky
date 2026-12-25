import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsMessageViewMember: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var id: String
        public var rev: String
        public var text: String
        public var sender: Bluesky.ChatBskyConvoDefsMessageViewSender
        @Named("sentAt")
        public var sentAt: String
        public var facets: [Bluesky.AppBskyRichtextFacet]?
        public var embed: Bluesky.ChatBskyConvoDefsMessageViewMember.Embed?
        public var reactions: [Bluesky.ChatBskyConvoDefsReactionView]?
        @Named("replyTo")
        public var replyTo: Bluesky.ChatBskyConvoDefsMessageViewMember.ReplyTo?

        public init(
            type: String,
            id: String,
            rev: String,
            text: String,
            sender: Bluesky.ChatBskyConvoDefsMessageViewSender,
            sentAt: String,
            facets: [Bluesky.AppBskyRichtextFacet]? = nil,
            embed: Bluesky.ChatBskyConvoDefsMessageViewMember.Embed? = nil,
            reactions: [Bluesky.ChatBskyConvoDefsReactionView]? = nil,
            replyTo: Bluesky.ChatBskyConvoDefsMessageViewMember.ReplyTo? = nil
        ) {
            self.type = type
            self.id = id
            self.rev = rev
            self.text = text
            self.sender = sender
            self.sentAt = sentAt
            self.facets = facets
            self.embed = embed
            self.reactions = reactions
            self.replyTo = replyTo
        }
    }
}

extension Bluesky.ChatBskyConvoDefsMessageViewMember {
    public enum Embed: Hashable, Sendable, JSON.Coded {
        indirect case appBskyEmbedRecordViewMember(Bluesky.AppBskyEmbedRecordViewMember)
        indirect case chatBskyEmbedJoinLinkView(Bluesky.ChatBskyEmbedJoinLinkView)
        case other(JSON)
        public static var coder: Bluesky.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["$type"] == .string("app.bsky.embed.record#view") {
                        return .appBskyEmbedRecordViewMember(try Bluesky.AppBskyEmbedRecordViewMember.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("chat.bsky.embed.joinLink#view") { return .chatBskyEmbedJoinLinkView(try Bluesky.ChatBskyEmbedJoinLinkView.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .appBskyEmbedRecordViewMember(let value): try Bluesky.AppBskyEmbedRecordViewMember.coder.json(value)
                    case .chatBskyEmbedJoinLinkView(let value): try Bluesky.ChatBskyEmbedJoinLinkView.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Bluesky.ChatBskyConvoDefsMessageViewMember {
    public enum ReplyTo: Hashable, Sendable, JSON.Coded {
        indirect case chatBskyConvoDefsMessageViewMember(Bluesky.ChatBskyConvoDefsMessageViewMember)
        indirect case chatBskyConvoDefsDeletedMessageViewMember(Bluesky.ChatBskyConvoDefsDeletedMessageViewMember)
        indirect case chatBskyConvoDefsMessageBeforeUserJoinedGroupView(Bluesky.ChatBskyConvoDefsMessageBeforeUserJoinedGroupView)
        case other(JSON)
        public static var coder: Bluesky.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#messageView") {
                        return .chatBskyConvoDefsMessageViewMember(try Bluesky.ChatBskyConvoDefsMessageViewMember.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#deletedMessageView") {
                        return .chatBskyConvoDefsDeletedMessageViewMember(try Bluesky.ChatBskyConvoDefsDeletedMessageViewMember.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#messageBeforeUserJoinedGroupView") {
                        return .chatBskyConvoDefsMessageBeforeUserJoinedGroupView(try Bluesky.ChatBskyConvoDefsMessageBeforeUserJoinedGroupView.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .chatBskyConvoDefsMessageViewMember(let value): try Bluesky.ChatBskyConvoDefsMessageViewMember.coder.json(value)
                    case .chatBskyConvoDefsDeletedMessageViewMember(let value): try Bluesky.ChatBskyConvoDefsDeletedMessageViewMember.coder.json(value)
                    case .chatBskyConvoDefsMessageBeforeUserJoinedGroupView(let value): try Bluesky.ChatBskyConvoDefsMessageBeforeUserJoinedGroupView.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
