public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsDirectConvo: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ChatBskyConvoDefsDirectConvo.TypeValue

        public init() {
            self.type = .chatBskyConvoDefsDirectConvo
        }

        private init(type: Bluesky.ChatBskyConvoDefsDirectConvo.TypeValue) {
            self.type = type
        }
    }
}

extension Bluesky.ChatBskyConvoDefsDirectConvo.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ChatBskyConvoDefsDirectConvo {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatBskyConvoDefsDirectConvo = "chat.bsky.convo.defs#directConvo"
    }
}
