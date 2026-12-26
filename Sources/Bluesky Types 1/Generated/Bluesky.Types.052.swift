public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsLogReadJoinRequests: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ChatBskyConvoDefsLogReadJoinRequests.TypeValue
        public var rev: String
        @Named("convoId")
        public var convoId: String

        public init(rev: String, convoId: String) {
            self.rev = rev
            self.convoId = convoId
            self.type = .chatBskyConvoDefsLogReadJoinRequests
        }

        private init(type: Bluesky.ChatBskyConvoDefsLogReadJoinRequests.TypeValue, rev: String, convoId: String) {
            self.type = type
            self.rev = rev
            self.convoId = convoId
        }
    }
}

extension Bluesky.ChatBskyConvoDefsLogReadJoinRequests.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ChatBskyConvoDefsLogReadJoinRequests {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatBskyConvoDefsLogReadJoinRequests = "chat.bsky.convo.defs#logReadJoinRequests"
    }
}
