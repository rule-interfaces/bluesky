import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsSystemMessageDataAddMember: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var member: Bluesky.ChatBskyConvoDefsSystemMessageReferredUser
        public var role: Bluesky.ChatBskyConvoDefsSystemMessageDataAddMember.Role
        @Named("addedBy")
        public var addedBy: Bluesky.ChatBskyConvoDefsSystemMessageReferredUser

        public init(
            type: String,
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

extension Bluesky.ChatBskyConvoDefsSystemMessageDataAddMember {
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
