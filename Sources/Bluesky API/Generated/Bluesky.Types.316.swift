import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsSystemMessageDataLockConvoPermanently: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        @Named("lockedBy")
        public var lockedBy: Bluesky.ChatBskyConvoDefsSystemMessageReferredUser

        public init(type: String, lockedBy: Bluesky.ChatBskyConvoDefsSystemMessageReferredUser) {
            self.type = type
            self.lockedBy = lockedBy
        }
    }
}
