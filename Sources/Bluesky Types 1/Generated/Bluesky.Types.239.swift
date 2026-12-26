public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsReplyRef: Hashable, Sendable, JSON.Coded {
        @Named("messageId")
        public var messageId: String

        public init(messageId: String) {
            self.messageId = messageId
        }
    }
}
