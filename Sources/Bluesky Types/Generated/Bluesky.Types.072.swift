public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsLogIncomingJoinRequest: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ChatBskyConvoDefsLogIncomingJoinRequest.TypeValue
        public var rev: String
        @Named("convoId")
        public var convoId: String
        public var member: Bluesky.ChatBskyActorDefsProfileViewBasic

        public init(rev: String, convoId: String, member: Bluesky.ChatBskyActorDefsProfileViewBasic) {
            self.rev = rev
            self.convoId = convoId
            self.member = member
            self.type = .chatBskyConvoDefsLogIncomingJoinRequest
        }

        private init(type: Bluesky.ChatBskyConvoDefsLogIncomingJoinRequest.TypeValue, rev: String, convoId: String, member: Bluesky.ChatBskyActorDefsProfileViewBasic) {
            self.type = type
            self.rev = rev
            self.convoId = convoId
            self.member = member
        }
    }
}

extension Bluesky.ChatBskyConvoDefsLogIncomingJoinRequest.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ChatBskyConvoDefsLogIncomingJoinRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatBskyConvoDefsLogIncomingJoinRequest = "chat.bsky.convo.defs#logIncomingJoinRequest"
    }
}
