import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyGroupDefsJoinRequestView: Hashable, Sendable, JSON.Coded {
        @Named("convoId")
        public var convoId: String
        @Named("requestedBy")
        public var requestedBy: Bluesky.ChatBskyActorDefsProfileViewBasic
        @Named("requestedAt")
        public var requestedAt: String

        public init(convoId: String, requestedBy: Bluesky.ChatBskyActorDefsProfileViewBasic, requestedAt: String) {
            self.convoId = convoId
            self.requestedBy = requestedBy
            self.requestedAt = requestedAt
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyModerationGetActorMetadataMetadata: Hashable, Sendable, JSON.Coded {
        @Named("messagesSent")
        public var messagesSent: Int64
        @Named("messagesReceived")
        public var messagesReceived: Int64
        public var convos: Int64
        @Named("convosStarted")
        public var convosStarted: Int64

        public init(messagesSent: Int64, messagesReceived: Int64, convos: Int64, convosStarted: Int64) {
            self.messagesSent = messagesSent
            self.messagesReceived = messagesReceived
            self.convos = convos
            self.convosStarted = convosStarted
        }
    }
}
