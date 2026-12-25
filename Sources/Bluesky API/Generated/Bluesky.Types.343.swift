import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsMessageRef: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var did: String
        @Named("convoId")
        public var convoId: String
        @Named("messageId")
        public var messageId: String

        public init(type: String, did: String, convoId: String, messageId: String) {
            self.type = type
            self.did = did
            self.convoId = convoId
            self.messageId = messageId
        }
    }
}
