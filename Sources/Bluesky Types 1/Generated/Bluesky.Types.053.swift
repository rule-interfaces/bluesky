public import Bluesky
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsDeletedMessageViewMember: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ChatBskyConvoDefsDeletedMessageViewMember.TypeValue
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
            self.type = .chatBskyConvoDefsDeletedMessageView
        }

        private init(
            type: Bluesky.ChatBskyConvoDefsDeletedMessageViewMember.TypeValue,
            id: String,
            rev: String,
            sender: Bluesky.ChatBskyConvoDefsMessageViewSender,
            sentAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.type = type
            self.id = id
            self.rev = rev
            self.sender = sender
            self.sentAt = sentAt
        }
    }
}

extension Bluesky.ChatBskyConvoDefsDeletedMessageViewMember.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ChatBskyConvoDefsDeletedMessageViewMember {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatBskyConvoDefsDeletedMessageView = "chat.bsky.convo.defs#deletedMessageView"
    }
}
