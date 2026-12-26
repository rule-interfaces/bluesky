public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsSystemMessageDataDisableJoinLink: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ChatBskyConvoDefsSystemMessageDataDisableJoinLink.TypeValue

        public init() {
            self.type = .chatBskyConvoDefsSystemMessageDataDisableJoinLink
        }

        private init(type: Bluesky.ChatBskyConvoDefsSystemMessageDataDisableJoinLink.TypeValue) {
            self.type = type
        }
    }
}

extension Bluesky.ChatBskyConvoDefsSystemMessageDataDisableJoinLink.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ChatBskyConvoDefsSystemMessageDataDisableJoinLink {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatBskyConvoDefsSystemMessageDataDisableJoinLink = "chat.bsky.convo.defs#systemMessageDataDisableJoinLink"
    }
}
