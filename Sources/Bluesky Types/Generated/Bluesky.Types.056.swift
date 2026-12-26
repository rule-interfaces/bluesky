public import Bluesky
public import Bluesky_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsLogReadMessage: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ChatBskyConvoDefsLogReadMessage.TypeValue
        public var rev: String
        @Named("convoId")
        public var convoId: String
        public var message: Bluesky.ChatBskyConvoDefsLogReadMessage.Message

        public init(rev: String, convoId: String, message: Bluesky.ChatBskyConvoDefsLogReadMessage.Message) {
            self.rev = rev
            self.convoId = convoId
            self.message = message
            self.type = .chatBskyConvoDefsLogReadMessage
        }

        private init(type: Bluesky.ChatBskyConvoDefsLogReadMessage.TypeValue, rev: String, convoId: String, message: Bluesky.ChatBskyConvoDefsLogReadMessage.Message) {
            self.type = type
            self.rev = rev
            self.convoId = convoId
            self.message = message
        }
    }
}

extension Bluesky.ChatBskyConvoDefsLogReadMessage.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ChatBskyConvoDefsLogReadMessage.Message {
    public static var coder: Bluesky.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#messageView") {
                    return .chatBskyConvoDefsMessageViewMember(try Bluesky.ChatBskyConvoDefsMessageViewMember.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#deletedMessageView") {
                    return .chatBskyConvoDefsDeletedMessageViewMember(try Bluesky.ChatBskyConvoDefsDeletedMessageViewMember.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#systemMessageView") {
                    return .chatBskyConvoDefsSystemMessageViewMember(try Bluesky.ChatBskyConvoDefsSystemMessageViewMember.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .chatBskyConvoDefsMessageViewMember(let value): try Bluesky.ChatBskyConvoDefsMessageViewMember.coder.json(value)
                case .chatBskyConvoDefsDeletedMessageViewMember(let value): try Bluesky.ChatBskyConvoDefsDeletedMessageViewMember.coder.json(value)
                case .chatBskyConvoDefsSystemMessageViewMember(let value): try Bluesky.ChatBskyConvoDefsSystemMessageViewMember.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Bluesky.ChatBskyConvoDefsLogReadMessage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatBskyConvoDefsLogReadMessage = "chat.bsky.convo.defs#logReadMessage"
    }
}

extension Bluesky.ChatBskyConvoDefsLogReadMessage {
    public enum Message: Hashable, Sendable, JSON.Coded {
        indirect case chatBskyConvoDefsMessageViewMember(Bluesky.ChatBskyConvoDefsMessageViewMember)
        indirect case chatBskyConvoDefsDeletedMessageViewMember(Bluesky.ChatBskyConvoDefsDeletedMessageViewMember)
        indirect case chatBskyConvoDefsSystemMessageViewMember(Bluesky.ChatBskyConvoDefsSystemMessageViewMember)
        case other(JSON)
    }
}
