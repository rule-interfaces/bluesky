public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyGroupDefsDisabledJoinLinkPreviewView: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ChatBskyGroupDefsDisabledJoinLinkPreviewView.TypeValue
        public var code: String

        public init(code: String) {
            self.code = code
            self.type = .chatBskyGroupDefsDisabledJoinLinkPreviewView
        }

        private init(type: Bluesky.ChatBskyGroupDefsDisabledJoinLinkPreviewView.TypeValue, code: String) {
            self.type = type
            self.code = code
        }
    }
}

extension Bluesky.ChatBskyGroupDefsDisabledJoinLinkPreviewView.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ChatBskyGroupDefsDisabledJoinLinkPreviewView {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatBskyGroupDefsDisabledJoinLinkPreviewView = "chat.bsky.group.defs#disabledJoinLinkPreviewView"
    }
}
