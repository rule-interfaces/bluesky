public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsSystemMessageDataMemberJoin: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ChatBskyConvoDefsSystemMessageDataMemberJoin.TypeValue
        public var member: Bluesky.ChatBskyConvoDefsSystemMessageReferredUser
        public var role: Bluesky.ChatBskyConvoDefsSystemMessageDataMemberJoin.Role
        @Named("approvedBy")
        public var approvedBy: Bluesky.ChatBskyConvoDefsSystemMessageReferredUser?

        public init(
            member: Bluesky.ChatBskyConvoDefsSystemMessageReferredUser,
            role: Bluesky.ChatBskyConvoDefsSystemMessageDataMemberJoin.Role,
            approvedBy: Bluesky.ChatBskyConvoDefsSystemMessageReferredUser? = nil
        ) {
            self.member = member
            self.role = role
            self.approvedBy = approvedBy
            self.type = .chatBskyConvoDefsSystemMessageDataMemberJoin
        }

        private init(
            type: Bluesky.ChatBskyConvoDefsSystemMessageDataMemberJoin.TypeValue,
            member: Bluesky.ChatBskyConvoDefsSystemMessageReferredUser,
            role: Bluesky.ChatBskyConvoDefsSystemMessageDataMemberJoin.Role,
            approvedBy: Bluesky.ChatBskyConvoDefsSystemMessageReferredUser?
        ) {
            self.type = type
            self.member = member
            self.role = role
            self.approvedBy = approvedBy
        }
    }
}

extension Bluesky.ChatBskyConvoDefsSystemMessageDataMemberJoin.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ChatBskyConvoDefsSystemMessageDataMemberJoin.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "owner": .owner
            case "standard": .standard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .owner: "owner"
        case .standard: "standard"
        case .other(let value): value
        }
    }
}

extension Bluesky.ChatBskyConvoDefsSystemMessageDataMemberJoin {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatBskyConvoDefsSystemMessageDataMemberJoin = "chat.bsky.convo.defs#systemMessageDataMemberJoin"
    }
}

extension Bluesky.ChatBskyConvoDefsSystemMessageDataMemberJoin {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case owner
        case standard
        case other(String)
    }
}
