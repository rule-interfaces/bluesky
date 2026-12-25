import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsReactionView: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var sender: Bluesky.ChatBskyConvoDefsReactionViewSender
        @Named("createdAt")
        public var createdAt: String

        public init(value: String, sender: Bluesky.ChatBskyConvoDefsReactionViewSender, createdAt: String) {
            self.value = value
            self.sender = sender
            self.createdAt = createdAt
        }
    }
}
