import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsDeletedMessageView: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var rev: String
        public var sender: Bluesky.ChatBskyConvoDefsMessageViewSender
        @Named("sentAt")
        public var sentAt: String

        public init(id: String, rev: String, sender: Bluesky.ChatBskyConvoDefsMessageViewSender, sentAt: String) {
            self.id = id
            self.rev = rev
            self.sender = sender
            self.sentAt = sentAt
        }
    }
}
