import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsLogDisableJoinLink: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var rev: String
        @Named("convoId")
        public var convoId: String
        public var message: Bluesky.ChatBskyConvoDefsSystemMessageView

        public init(type: String, rev: String, convoId: String, message: Bluesky.ChatBskyConvoDefsSystemMessageView) {
            self.type = type
            self.rev = rev
            self.convoId = convoId
            self.message = message
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsLogIncomingJoinRequest: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var rev: String
        @Named("convoId")
        public var convoId: String
        public var member: Bluesky.ChatBskyActorDefsProfileViewBasic

        public init(type: String, rev: String, convoId: String, member: Bluesky.ChatBskyActorDefsProfileViewBasic) {
            self.type = type
            self.rev = rev
            self.convoId = convoId
            self.member = member
        }
    }
}
