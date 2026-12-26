public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyActorDefsDirectConvoMember: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ChatBskyActorDefsDirectConvoMember.TypeValue

        public init() {
            self.type = .chatBskyActorDefsDirectConvoMember
        }

        private init(type: Bluesky.ChatBskyActorDefsDirectConvoMember.TypeValue) {
            self.type = type
        }
    }
}

extension Bluesky.ChatBskyActorDefsDirectConvoMember.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ChatBskyActorDefsDirectConvoMember {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatBskyActorDefsDirectConvoMember = "chat.bsky.actor.defs#directConvoMember"
    }
}
