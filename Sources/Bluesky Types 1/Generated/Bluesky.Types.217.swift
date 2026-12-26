public import Bluesky
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsReactionView: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var sender: Bluesky.ChatBskyConvoDefsReactionViewSender
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(value: String, sender: Bluesky.ChatBskyConvoDefsReactionViewSender, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.value = value
            self.sender = sender
            self.createdAt = createdAt
        }
    }
}
