public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsSystemMessageDataLockConvo: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ChatBskyConvoDefsSystemMessageDataLockConvo.TypeValue
        @Named("lockedBy")
        public var lockedBy: Bluesky.ChatBskyConvoDefsSystemMessageReferredUser

        public init(lockedBy: Bluesky.ChatBskyConvoDefsSystemMessageReferredUser) {
            self.lockedBy = lockedBy
            self.type = .chatBskyConvoDefsSystemMessageDataLockConvo
        }

        private init(type: Bluesky.ChatBskyConvoDefsSystemMessageDataLockConvo.TypeValue, lockedBy: Bluesky.ChatBskyConvoDefsSystemMessageReferredUser) {
            self.type = type
            self.lockedBy = lockedBy
        }
    }
}

extension Bluesky.ChatBskyConvoDefsSystemMessageDataLockConvo.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ChatBskyConvoDefsSystemMessageDataLockConvo {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatBskyConvoDefsSystemMessageDataLockConvo = "chat.bsky.convo.defs#systemMessageDataLockConvo"
    }
}
