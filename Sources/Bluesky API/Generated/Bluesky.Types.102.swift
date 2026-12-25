import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsLogWithdrawOutgoingJoinRequest: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var rev: String
        @Named("convoId")
        public var convoId: String

        public init(type: String, rev: String, convoId: String) {
            self.type = type
            self.rev = rev
            self.convoId = convoId
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsLogReadJoinRequests: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var rev: String
        @Named("convoId")
        public var convoId: String

        public init(type: String, rev: String, convoId: String) {
            self.type = type
            self.rev = rev
            self.convoId = convoId
        }
    }
}
