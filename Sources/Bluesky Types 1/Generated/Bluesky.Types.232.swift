public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsSystemMessageDataCreateJoinLink: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ChatBskyConvoDefsSystemMessageDataCreateJoinLink.TypeValue

        public init() {
            self.type = .chatBskyConvoDefsSystemMessageDataCreateJoinLink
        }

        private init(type: Bluesky.ChatBskyConvoDefsSystemMessageDataCreateJoinLink.TypeValue) {
            self.type = type
        }
    }
}

extension Bluesky.ChatBskyConvoDefsSystemMessageDataCreateJoinLink.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ChatBskyConvoDefsSystemMessageDataCreateJoinLink {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatBskyConvoDefsSystemMessageDataCreateJoinLink = "chat.bsky.convo.defs#systemMessageDataCreateJoinLink"
    }
}
