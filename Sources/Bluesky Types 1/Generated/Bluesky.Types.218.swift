public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsMessageBeforeUserJoinedGroupView: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ChatBskyConvoDefsMessageBeforeUserJoinedGroupView.TypeValue

        public init() {
            self.type = .chatBskyConvoDefsMessageBeforeUserJoinedGroupView
        }

        private init(type: Bluesky.ChatBskyConvoDefsMessageBeforeUserJoinedGroupView.TypeValue) {
            self.type = type
        }
    }
}

extension Bluesky.ChatBskyConvoDefsMessageBeforeUserJoinedGroupView.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ChatBskyConvoDefsMessageBeforeUserJoinedGroupView {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatBskyConvoDefsMessageBeforeUserJoinedGroupView = "chat.bsky.convo.defs#messageBeforeUserJoinedGroupView"
    }
}
