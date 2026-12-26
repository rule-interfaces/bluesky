public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyModerationDefsDirectConvo: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ChatBskyModerationDefsDirectConvo.TypeValue

        public init() {
            self.type = .chatBskyModerationDefsDirectConvo
        }

        private init(type: Bluesky.ChatBskyModerationDefsDirectConvo.TypeValue) {
            self.type = type
        }
    }
}

extension Bluesky.ChatBskyModerationDefsDirectConvo.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ChatBskyModerationDefsDirectConvo {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatBskyModerationDefsDirectConvo = "chat.bsky.moderation.defs#directConvo"
    }
}
