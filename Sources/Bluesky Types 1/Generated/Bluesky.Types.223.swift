public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyActorDefsPastGroupConvoMember: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ChatBskyActorDefsPastGroupConvoMember.TypeValue

        public init() {
            self.type = .chatBskyActorDefsPastGroupConvoMember
        }

        private init(type: Bluesky.ChatBskyActorDefsPastGroupConvoMember.TypeValue) {
            self.type = type
        }
    }
}

extension Bluesky.ChatBskyActorDefsPastGroupConvoMember.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ChatBskyActorDefsPastGroupConvoMember {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatBskyActorDefsPastGroupConvoMember = "chat.bsky.actor.defs#pastGroupConvoMember"
    }
}
