import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsMessageAndReactionView: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var message: Bluesky.ChatBskyConvoDefsMessageView
        public var reaction: Bluesky.ChatBskyConvoDefsReactionView

        public init(type: String, message: Bluesky.ChatBskyConvoDefsMessageView, reaction: Bluesky.ChatBskyConvoDefsReactionView) {
            self.type = type
            self.message = message
            self.reaction = reaction
        }
    }
}
