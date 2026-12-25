import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsSystemMessageDataUnlockConvo: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        @Named("unlockedBy")
        public var unlockedBy: Bluesky.ChatBskyConvoDefsSystemMessageReferredUser

        public init(type: String, unlockedBy: Bluesky.ChatBskyConvoDefsSystemMessageReferredUser) {
            self.type = type
            self.unlockedBy = unlockedBy
        }
    }
}
