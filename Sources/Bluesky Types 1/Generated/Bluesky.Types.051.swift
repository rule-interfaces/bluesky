public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsLogWithdrawOutgoingJoinRequest: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ChatBskyConvoDefsLogWithdrawOutgoingJoinRequest.TypeValue
        public var rev: String
        @Named("convoId")
        public var convoId: String

        public init(rev: String, convoId: String) {
            self.rev = rev
            self.convoId = convoId
            self.type = .chatBskyConvoDefsLogWithdrawOutgoingJoinRequest
        }

        private init(type: Bluesky.ChatBskyConvoDefsLogWithdrawOutgoingJoinRequest.TypeValue, rev: String, convoId: String) {
            self.type = type
            self.rev = rev
            self.convoId = convoId
        }
    }
}

extension Bluesky.ChatBskyConvoDefsLogWithdrawOutgoingJoinRequest.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ChatBskyConvoDefsLogWithdrawOutgoingJoinRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatBskyConvoDefsLogWithdrawOutgoingJoinRequest = "chat.bsky.convo.defs#logWithdrawOutgoingJoinRequest"
    }
}
