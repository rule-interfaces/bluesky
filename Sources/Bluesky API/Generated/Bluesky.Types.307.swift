import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyActorDefsGroupConvoMember: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var role: Bluesky.ChatBskyActorDefsGroupConvoMember.Role
        @Named("addedBy")
        public var addedBy: Bluesky.ChatBskyActorDefsProfileViewBasic?

        public init(type: String, role: Bluesky.ChatBskyActorDefsGroupConvoMember.Role, addedBy: Bluesky.ChatBskyActorDefsProfileViewBasic? = nil) {
            self.type = type
            self.role = role
            self.addedBy = addedBy
        }
    }
}

extension Bluesky.ChatBskyActorDefsGroupConvoMember {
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
