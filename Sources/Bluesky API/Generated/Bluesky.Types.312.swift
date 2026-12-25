import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsSystemMessageDataMemberJoin: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var member: Bluesky.ChatBskyConvoDefsSystemMessageReferredUser
        public var role: Bluesky.ChatBskyConvoDefsSystemMessageDataMemberJoin.Role
        @Named("approvedBy")
        public var approvedBy: Bluesky.ChatBskyConvoDefsSystemMessageReferredUser?

        public init(
            type: String,
            member: Bluesky.ChatBskyConvoDefsSystemMessageReferredUser,
            role: Bluesky.ChatBskyConvoDefsSystemMessageDataMemberJoin.Role,
            approvedBy: Bluesky.ChatBskyConvoDefsSystemMessageReferredUser? = nil
        ) {
            self.type = type
            self.member = member
            self.role = role
            self.approvedBy = approvedBy
        }
    }
}

extension Bluesky.ChatBskyConvoDefsSystemMessageDataMemberJoin {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case owner
        case standard
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "owner": .owner
                case "standard": .standard
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .owner: "owner"
            case .standard: "standard"
            case .other(let value): value
            }
        }
    }
}
