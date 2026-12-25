import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsDeletedMessageViewMember: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var id: String
        public var rev: String
        public var sender: Bluesky.ChatBskyConvoDefsMessageViewSender
        @Named("sentAt")
        public var sentAt: String

        public init(type: String, id: String, rev: String, sender: Bluesky.ChatBskyConvoDefsMessageViewSender, sentAt: String) {
            self.type = type
            self.id = id
            self.rev = rev
            self.sender = sender
            self.sentAt = sentAt
        }
    }
}
