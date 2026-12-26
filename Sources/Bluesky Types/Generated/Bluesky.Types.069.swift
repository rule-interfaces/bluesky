public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsLogEditJoinLink: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ChatBskyConvoDefsLogEditJoinLink.TypeValue
        public var rev: String
        @Named("convoId")
        public var convoId: String
        public var message: Bluesky.ChatBskyConvoDefsSystemMessageView

        public init(rev: String, convoId: String, message: Bluesky.ChatBskyConvoDefsSystemMessageView) {
            self.rev = rev
            self.convoId = convoId
            self.message = message
            self.type = .chatBskyConvoDefsLogEditJoinLink
        }

        private init(type: Bluesky.ChatBskyConvoDefsLogEditJoinLink.TypeValue, rev: String, convoId: String, message: Bluesky.ChatBskyConvoDefsSystemMessageView) {
            self.type = type
            self.rev = rev
            self.convoId = convoId
            self.message = message
        }
    }
}

extension Bluesky.ChatBskyConvoDefsLogEditJoinLink.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ChatBskyConvoDefsLogEditJoinLink {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatBskyConvoDefsLogEditJoinLink = "chat.bsky.convo.defs#logEditJoinLink"
    }
}
