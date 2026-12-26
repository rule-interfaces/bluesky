public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyGroupDefsInvalidJoinLinkPreviewView: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ChatBskyGroupDefsInvalidJoinLinkPreviewView.TypeValue
        public var code: String

        public init(code: String) {
            self.code = code
            self.type = .chatBskyGroupDefsInvalidJoinLinkPreviewView
        }

        private init(type: Bluesky.ChatBskyGroupDefsInvalidJoinLinkPreviewView.TypeValue, code: String) {
            self.type = type
            self.code = code
        }
    }
}

extension Bluesky.ChatBskyGroupDefsInvalidJoinLinkPreviewView.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ChatBskyGroupDefsInvalidJoinLinkPreviewView {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatBskyGroupDefsInvalidJoinLinkPreviewView = "chat.bsky.group.defs#invalidJoinLinkPreviewView"
    }
}
