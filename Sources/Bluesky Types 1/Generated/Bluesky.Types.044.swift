public import Bluesky
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsDeletedMessageView: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var rev: String
        public var sender: Bluesky.ChatBskyConvoDefsMessageViewSender
        @Named("sentAt")
        public var sentAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(id: String, rev: String, sender: Bluesky.ChatBskyConvoDefsMessageViewSender, sentAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.id = id
            self.rev = rev
            self.sender = sender
            self.sentAt = sentAt
        }
    }
}
