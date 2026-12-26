public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyActorDefsGroupConvoMember: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ChatBskyActorDefsGroupConvoMember.TypeValue
        public var role: Bluesky.ChatBskyActorDefsGroupConvoMember.Role
        @Named("addedBy")
        public var addedBy: Bluesky.ChatBskyActorDefsProfileViewBasic?

        public init(role: Bluesky.ChatBskyActorDefsGroupConvoMember.Role, addedBy: Bluesky.ChatBskyActorDefsProfileViewBasic? = nil) {
            self.role = role
            self.addedBy = addedBy
            self.type = .chatBskyActorDefsGroupConvoMember
        }

        private init(type: Bluesky.ChatBskyActorDefsGroupConvoMember.TypeValue, role: Bluesky.ChatBskyActorDefsGroupConvoMember.Role, addedBy: Bluesky.ChatBskyActorDefsProfileViewBasic?) {
            self.type = type
            self.role = role
            self.addedBy = addedBy
        }
    }
}

extension Bluesky.ChatBskyActorDefsGroupConvoMember.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ChatBskyActorDefsGroupConvoMember.Role {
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

extension Bluesky.ChatBskyActorDefsGroupConvoMember {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatBskyActorDefsGroupConvoMember = "chat.bsky.actor.defs#groupConvoMember"
    }
}

extension Bluesky.ChatBskyActorDefsGroupConvoMember {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case owner
        case standard
        case other(String)
    }
}
