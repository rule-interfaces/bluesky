public import Bluesky
public import Bluesky_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsMessageAndReactionView: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ChatBskyConvoDefsMessageAndReactionView.TypeValue
        public var message: Bluesky.ChatBskyConvoDefsMessageView
        public var reaction: Bluesky.ChatBskyConvoDefsReactionView

        public init(message: Bluesky.ChatBskyConvoDefsMessageView, reaction: Bluesky.ChatBskyConvoDefsReactionView) {
            self.message = message
            self.reaction = reaction
            self.type = .chatBskyConvoDefsMessageAndReactionView
        }

        private init(type: Bluesky.ChatBskyConvoDefsMessageAndReactionView.TypeValue, message: Bluesky.ChatBskyConvoDefsMessageView, reaction: Bluesky.ChatBskyConvoDefsReactionView) {
            self.type = type
            self.message = message
            self.reaction = reaction
        }
    }
}

extension Bluesky.ChatBskyConvoDefsMessageAndReactionView.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ChatBskyConvoDefsMessageAndReactionView {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatBskyConvoDefsMessageAndReactionView = "chat.bsky.convo.defs#messageAndReactionView"
    }
}
