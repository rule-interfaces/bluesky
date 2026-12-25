import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyEmbedJoinLinkView: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        @Named("joinLinkPreview")
        public var joinLinkPreview: Bluesky.ChatBskyEmbedJoinLinkView.JoinLinkPreview

        public init(type: String, joinLinkPreview: Bluesky.ChatBskyEmbedJoinLinkView.JoinLinkPreview) {
            self.type = type
            self.joinLinkPreview = joinLinkPreview
        }
    }
}

extension Bluesky.ChatBskyEmbedJoinLinkView {
    public enum JoinLinkPreview: Hashable, Sendable, JSON.Coded {
        indirect case chatBskyGroupDefsJoinLinkPreviewView(Bluesky.ChatBskyGroupDefsJoinLinkPreviewView)
        indirect case chatBskyGroupDefsDisabledJoinLinkPreviewView(Bluesky.ChatBskyGroupDefsDisabledJoinLinkPreviewView)
        indirect case chatBskyGroupDefsInvalidJoinLinkPreviewView(Bluesky.ChatBskyGroupDefsInvalidJoinLinkPreviewView)
        case other(JSON)
        public static var coder: Bluesky.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["$type"] == .string("chat.bsky.group.defs#joinLinkPreviewView") {
                        return .chatBskyGroupDefsJoinLinkPreviewView(try Bluesky.ChatBskyGroupDefsJoinLinkPreviewView.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("chat.bsky.group.defs#disabledJoinLinkPreviewView") {
                        return .chatBskyGroupDefsDisabledJoinLinkPreviewView(try Bluesky.ChatBskyGroupDefsDisabledJoinLinkPreviewView.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("chat.bsky.group.defs#invalidJoinLinkPreviewView") {
                        return .chatBskyGroupDefsInvalidJoinLinkPreviewView(try Bluesky.ChatBskyGroupDefsInvalidJoinLinkPreviewView.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .chatBskyGroupDefsJoinLinkPreviewView(let value): try Bluesky.ChatBskyGroupDefsJoinLinkPreviewView.coder.json(value)
                    case .chatBskyGroupDefsDisabledJoinLinkPreviewView(let value): try Bluesky.ChatBskyGroupDefsDisabledJoinLinkPreviewView.coder.json(value)
                    case .chatBskyGroupDefsInvalidJoinLinkPreviewView(let value): try Bluesky.ChatBskyGroupDefsInvalidJoinLinkPreviewView.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
