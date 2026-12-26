public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsSystemMessageDataLockConvoPermanently: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ChatBskyConvoDefsSystemMessageDataLockConvoPermanently.TypeValue
        @Named("lockedBy")
        public var lockedBy: Bluesky.ChatBskyConvoDefsSystemMessageReferredUser

        public init(lockedBy: Bluesky.ChatBskyConvoDefsSystemMessageReferredUser) {
            self.lockedBy = lockedBy
            self.type = .chatBskyConvoDefsSystemMessageDataLockConvoPermanently
        }

        private init(type: Bluesky.ChatBskyConvoDefsSystemMessageDataLockConvoPermanently.TypeValue, lockedBy: Bluesky.ChatBskyConvoDefsSystemMessageReferredUser) {
            self.type = type
            self.lockedBy = lockedBy
        }
    }
}

extension Bluesky.ChatBskyConvoDefsSystemMessageDataLockConvoPermanently.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ChatBskyConvoDefsSystemMessageDataLockConvoPermanently {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatBskyConvoDefsSystemMessageDataLockConvoPermanently = "chat.bsky.convo.defs#systemMessageDataLockConvoPermanently"
    }
}
