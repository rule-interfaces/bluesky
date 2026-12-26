public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsLogApproveJoinRequest: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ChatBskyConvoDefsLogApproveJoinRequest.TypeValue
        public var rev: String
        @Named("convoId")
        public var convoId: String
        public var member: Bluesky.ChatBskyActorDefsProfileViewBasic

        public init(rev: String, convoId: String, member: Bluesky.ChatBskyActorDefsProfileViewBasic) {
            self.rev = rev
            self.convoId = convoId
            self.member = member
            self.type = .chatBskyConvoDefsLogApproveJoinRequest
        }

        private init(type: Bluesky.ChatBskyConvoDefsLogApproveJoinRequest.TypeValue, rev: String, convoId: String, member: Bluesky.ChatBskyActorDefsProfileViewBasic) {
            self.type = type
            self.rev = rev
            self.convoId = convoId
            self.member = member
        }
    }
}

extension Bluesky.ChatBskyConvoDefsLogApproveJoinRequest.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ChatBskyConvoDefsLogApproveJoinRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatBskyConvoDefsLogApproveJoinRequest = "chat.bsky.convo.defs#logApproveJoinRequest"
    }
}
