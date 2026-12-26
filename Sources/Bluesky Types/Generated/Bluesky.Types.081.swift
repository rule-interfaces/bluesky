public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoSendMessageBatchBatchItem: Hashable, Sendable, JSON.Coded {
        @Named("convoId")
        public var convoId: String
        public var message: Bluesky.ChatBskyConvoDefsMessageInput

        public init(convoId: String, message: Bluesky.ChatBskyConvoDefsMessageInput) {
            self.convoId = convoId
            self.message = message
        }
    }
}
