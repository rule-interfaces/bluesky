public import Bluesky
public import Bluesky_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsConvoViewMember: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ChatBskyConvoDefsConvoViewMember.TypeValue
        public var id: String
        public var rev: String
        public var members: [Bluesky.ChatBskyActorDefsProfileViewBasic]
        public var muted: Bool
        @Named("unreadCount")
        public var unreadCount: Int64
        @Named("lastMessage")
        public var lastMessage: Bluesky.ChatBskyConvoDefsConvoViewMember.LastMessage?
        @Named("lastReaction")
        public var lastReaction: Bluesky.ChatBskyConvoDefsMessageAndReactionView?
        public var status: Bluesky.ChatBskyConvoDefsConvoViewMember.Status?
        public var kind: Bluesky.ChatBskyConvoDefsConvoViewMember.Kind?

        public init(
            id: String,
            rev: String,
            members: [Bluesky.ChatBskyActorDefsProfileViewBasic],
            muted: Bool,
            unreadCount: Int64,
            lastMessage: Bluesky.ChatBskyConvoDefsConvoViewMember.LastMessage? = nil,
            lastReaction: Bluesky.ChatBskyConvoDefsMessageAndReactionView? = nil,
            status: Bluesky.ChatBskyConvoDefsConvoViewMember.Status? = nil,
            kind: Bluesky.ChatBskyConvoDefsConvoViewMember.Kind? = nil
        ) {
            self.id = id
            self.rev = rev
            self.members = members
            self.muted = muted
            self.unreadCount = unreadCount
            self.lastMessage = lastMessage
            self.lastReaction = lastReaction
            self.status = status
            self.kind = kind
            self.type = .chatBskyConvoDefsConvoView
        }

        private init(
            type: Bluesky.ChatBskyConvoDefsConvoViewMember.TypeValue,
            id: String,
            rev: String,
            members: [Bluesky.ChatBskyActorDefsProfileViewBasic],
            muted: Bool,
            unreadCount: Int64,
            lastMessage: Bluesky.ChatBskyConvoDefsConvoViewMember.LastMessage?,
            lastReaction: Bluesky.ChatBskyConvoDefsMessageAndReactionView?,
            status: Bluesky.ChatBskyConvoDefsConvoViewMember.Status?,
            kind: Bluesky.ChatBskyConvoDefsConvoViewMember.Kind?
        ) {
            self.type = type
            self.id = id
            self.rev = rev
            self.members = members
            self.muted = muted
            self.unreadCount = unreadCount
            self.lastMessage = lastMessage
            self.lastReaction = lastReaction
            self.status = status
            self.kind = kind
        }
    }
}

extension Bluesky.ChatBskyConvoDefsConvoViewMember.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ChatBskyConvoDefsConvoViewMember.LastMessage {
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

extension Bluesky.ChatBskyConvoDefsConvoViewMember.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "request": .request
            case "accepted": .accepted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .request: "request"
        case .accepted: "accepted"
        case .other(let value): value
        }
    }
}

extension Bluesky.ChatBskyConvoDefsConvoViewMember.Kind {
    public static var coder: Bluesky.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#groupConvo") {
                    return .chatBskyConvoDefsGroupConvo(try Bluesky.ChatBskyConvoDefsGroupConvo.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#directConvo") {
                    return .chatBskyConvoDefsDirectConvo(try Bluesky.ChatBskyConvoDefsDirectConvo.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .chatBskyConvoDefsDirectConvo(let value): try Bluesky.ChatBskyConvoDefsDirectConvo.coder.json(value)
                case .chatBskyConvoDefsGroupConvo(let value): try Bluesky.ChatBskyConvoDefsGroupConvo.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Bluesky.ChatBskyConvoDefsConvoViewMember {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatBskyConvoDefsConvoView = "chat.bsky.convo.defs#convoView"
    }
}

extension Bluesky.ChatBskyConvoDefsConvoViewMember {
    public enum LastMessage: Hashable, Sendable, JSON.Coded {
        indirect case chatBskyConvoDefsMessageViewMember(Bluesky.ChatBskyConvoDefsMessageViewMember)
        indirect case chatBskyConvoDefsDeletedMessageViewMember(Bluesky.ChatBskyConvoDefsDeletedMessageViewMember)
        indirect case chatBskyConvoDefsSystemMessageViewMember(Bluesky.ChatBskyConvoDefsSystemMessageViewMember)
        case other(JSON)
    }
}

extension Bluesky.ChatBskyConvoDefsConvoViewMember {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case request
        case accepted
        case other(String)
    }
}

extension Bluesky.ChatBskyConvoDefsConvoViewMember {
    public enum Kind: Hashable, Sendable, JSON.Coded {
        indirect case chatBskyConvoDefsDirectConvo(Bluesky.ChatBskyConvoDefsDirectConvo)
        indirect case chatBskyConvoDefsGroupConvo(Bluesky.ChatBskyConvoDefsGroupConvo)
        case other(JSON)
    }
}
