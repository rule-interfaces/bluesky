public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsSystemMessageDataUnlockConvo: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ChatBskyConvoDefsSystemMessageDataUnlockConvo.TypeValue
        @Named("unlockedBy")
        public var unlockedBy: Bluesky.ChatBskyConvoDefsSystemMessageReferredUser

        public init(unlockedBy: Bluesky.ChatBskyConvoDefsSystemMessageReferredUser) {
            self.unlockedBy = unlockedBy
            self.type = .chatBskyConvoDefsSystemMessageDataUnlockConvo
        }

        private init(type: Bluesky.ChatBskyConvoDefsSystemMessageDataUnlockConvo.TypeValue, unlockedBy: Bluesky.ChatBskyConvoDefsSystemMessageReferredUser) {
            self.type = type
            self.unlockedBy = unlockedBy
        }
    }
}

extension Bluesky.ChatBskyConvoDefsSystemMessageDataUnlockConvo.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ChatBskyConvoDefsSystemMessageDataUnlockConvo {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatBskyConvoDefsSystemMessageDataUnlockConvo = "chat.bsky.convo.defs#systemMessageDataUnlockConvo"
    }
}
