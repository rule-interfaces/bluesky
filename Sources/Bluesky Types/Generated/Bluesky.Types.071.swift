public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsLogDisableJoinLink: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ChatBskyConvoDefsLogDisableJoinLink.TypeValue
        public var rev: String
        @Named("convoId")
        public var convoId: String
        public var message: Bluesky.ChatBskyConvoDefsSystemMessageView

        public init(rev: String, convoId: String, message: Bluesky.ChatBskyConvoDefsSystemMessageView) {
            self.rev = rev
            self.convoId = convoId
            self.message = message
            self.type = .chatBskyConvoDefsLogDisableJoinLink
        }

        private init(type: Bluesky.ChatBskyConvoDefsLogDisableJoinLink.TypeValue, rev: String, convoId: String, message: Bluesky.ChatBskyConvoDefsSystemMessageView) {
            self.type = type
            self.rev = rev
            self.convoId = convoId
            self.message = message
        }
    }
}

extension Bluesky.ChatBskyConvoDefsLogDisableJoinLink.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ChatBskyConvoDefsLogDisableJoinLink {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatBskyConvoDefsLogDisableJoinLink = "chat.bsky.convo.defs#logDisableJoinLink"
    }
}
