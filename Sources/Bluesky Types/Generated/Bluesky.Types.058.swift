public import Bluesky
public import Bluesky_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsLogRemoveReaction: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ChatBskyConvoDefsLogRemoveReaction.TypeValue
        public var rev: String
        @Named("convoId")
        public var convoId: String
        public var message: Bluesky.ChatBskyConvoDefsLogRemoveReaction.Message
        public var reaction: Bluesky.ChatBskyConvoDefsReactionView
        @Named("relatedProfiles")
        public var relatedProfiles: [Bluesky.ChatBskyActorDefsProfileViewBasic]?

        public init(
            rev: String,
            convoId: String,
            message: Bluesky.ChatBskyConvoDefsLogRemoveReaction.Message,
            reaction: Bluesky.ChatBskyConvoDefsReactionView,
            relatedProfiles: [Bluesky.ChatBskyActorDefsProfileViewBasic]? = nil
        ) {
            self.rev = rev
            self.convoId = convoId
            self.message = message
            self.reaction = reaction
            self.relatedProfiles = relatedProfiles
            self.type = .chatBskyConvoDefsLogRemoveReaction
        }

        private init(
            type: Bluesky.ChatBskyConvoDefsLogRemoveReaction.TypeValue,
            rev: String,
            convoId: String,
            message: Bluesky.ChatBskyConvoDefsLogRemoveReaction.Message,
            reaction: Bluesky.ChatBskyConvoDefsReactionView,
            relatedProfiles: [Bluesky.ChatBskyActorDefsProfileViewBasic]?
        ) {
            self.type = type
            self.rev = rev
            self.convoId = convoId
            self.message = message
            self.reaction = reaction
            self.relatedProfiles = relatedProfiles
        }
    }
}

extension Bluesky.ChatBskyConvoDefsLogRemoveReaction.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ChatBskyConvoDefsLogRemoveReaction.Message {
    public static var coder: Bluesky.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#messageView") {
                    return .chatBskyConvoDefsMessageViewMember(try Bluesky.ChatBskyConvoDefsMessageViewMember.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#deletedMessageView") {
                    return .chatBskyConvoDefsDeletedMessageViewMember(try Bluesky.ChatBskyConvoDefsDeletedMessageViewMember.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .chatBskyConvoDefsMessageViewMember(let value): try Bluesky.ChatBskyConvoDefsMessageViewMember.coder.json(value)
                case .chatBskyConvoDefsDeletedMessageViewMember(let value): try Bluesky.ChatBskyConvoDefsDeletedMessageViewMember.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Bluesky.ChatBskyConvoDefsLogRemoveReaction {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatBskyConvoDefsLogRemoveReaction = "chat.bsky.convo.defs#logRemoveReaction"
    }
}

extension Bluesky.ChatBskyConvoDefsLogRemoveReaction {
    public enum Message: Hashable, Sendable, JSON.Coded {
        indirect case chatBskyConvoDefsMessageViewMember(Bluesky.ChatBskyConvoDefsMessageViewMember)
        indirect case chatBskyConvoDefsDeletedMessageViewMember(Bluesky.ChatBskyConvoDefsDeletedMessageViewMember)
        case other(JSON)
    }
}
