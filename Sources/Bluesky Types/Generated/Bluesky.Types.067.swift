public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsLogEditGroup: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ChatBskyConvoDefsLogEditGroup.TypeValue
        public var rev: String
        @Named("convoId")
        public var convoId: String
        public var message: Bluesky.ChatBskyConvoDefsSystemMessageView

        public init(rev: String, convoId: String, message: Bluesky.ChatBskyConvoDefsSystemMessageView) {
            self.rev = rev
            self.convoId = convoId
            self.message = message
            self.type = .chatBskyConvoDefsLogEditGroup
        }

        private init(type: Bluesky.ChatBskyConvoDefsLogEditGroup.TypeValue, rev: String, convoId: String, message: Bluesky.ChatBskyConvoDefsSystemMessageView) {
            self.type = type
            self.rev = rev
            self.convoId = convoId
            self.message = message
        }
    }
}

extension Bluesky.ChatBskyConvoDefsLogEditGroup.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ChatBskyConvoDefsLogEditGroup {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatBskyConvoDefsLogEditGroup = "chat.bsky.convo.defs#logEditGroup"
    }
}
