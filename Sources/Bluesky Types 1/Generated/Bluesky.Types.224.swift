public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsSystemMessageDataAddMember: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ChatBskyConvoDefsSystemMessageDataAddMember.TypeValue
        public var member: Bluesky.ChatBskyConvoDefsSystemMessageReferredUser
        public var role: Bluesky.ChatBskyConvoDefsSystemMessageDataAddMember.Role
        @Named("addedBy")
        public var addedBy: Bluesky.ChatBskyConvoDefsSystemMessageReferredUser

        public init(
            member: Bluesky.ChatBskyConvoDefsSystemMessageReferredUser,
            role: Bluesky.ChatBskyConvoDefsSystemMessageDataAddMember.Role,
            addedBy: Bluesky.ChatBskyConvoDefsSystemMessageReferredUser
        ) {
            self.member = member
            self.role = role
            self.addedBy = addedBy
            self.type = .chatBskyConvoDefsSystemMessageDataAddMember
        }

        private init(
            type: Bluesky.ChatBskyConvoDefsSystemMessageDataAddMember.TypeValue,
            member: Bluesky.ChatBskyConvoDefsSystemMessageReferredUser,
            role: Bluesky.ChatBskyConvoDefsSystemMessageDataAddMember.Role,
            addedBy: Bluesky.ChatBskyConvoDefsSystemMessageReferredUser
        ) {
            self.type = type
            self.member = member
            self.role = role
            self.addedBy = addedBy
        }
    }
}

extension Bluesky.ChatBskyConvoDefsSystemMessageDataAddMember.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ChatBskyConvoDefsSystemMessageDataAddMember.Role {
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

extension Bluesky.ChatBskyConvoDefsSystemMessageDataAddMember {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatBskyConvoDefsSystemMessageDataAddMember = "chat.bsky.convo.defs#systemMessageDataAddMember"
    }
}

extension Bluesky.ChatBskyConvoDefsSystemMessageDataAddMember {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case owner
        case standard
        case other(String)
    }
}
