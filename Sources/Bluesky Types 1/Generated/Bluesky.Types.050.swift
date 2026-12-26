public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsLogOutgoingJoinRequest: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ChatBskyConvoDefsLogOutgoingJoinRequest.TypeValue
        public var rev: String
        @Named("convoId")
        public var convoId: String

        public init(rev: String, convoId: String) {
            self.rev = rev
            self.convoId = convoId
            self.type = .chatBskyConvoDefsLogOutgoingJoinRequest
        }

        private init(type: Bluesky.ChatBskyConvoDefsLogOutgoingJoinRequest.TypeValue, rev: String, convoId: String) {
            self.type = type
            self.rev = rev
            self.convoId = convoId
        }
    }
}

extension Bluesky.ChatBskyConvoDefsLogOutgoingJoinRequest.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ChatBskyConvoDefsLogOutgoingJoinRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatBskyConvoDefsLogOutgoingJoinRequest = "chat.bsky.convo.defs#logOutgoingJoinRequest"
    }
}
