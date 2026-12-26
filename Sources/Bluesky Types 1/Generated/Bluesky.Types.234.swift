public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsSystemMessageDataEnableJoinLink: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ChatBskyConvoDefsSystemMessageDataEnableJoinLink.TypeValue

        public init() {
            self.type = .chatBskyConvoDefsSystemMessageDataEnableJoinLink
        }

        private init(type: Bluesky.ChatBskyConvoDefsSystemMessageDataEnableJoinLink.TypeValue) {
            self.type = type
        }
    }
}

extension Bluesky.ChatBskyConvoDefsSystemMessageDataEnableJoinLink.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ChatBskyConvoDefsSystemMessageDataEnableJoinLink {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatBskyConvoDefsSystemMessageDataEnableJoinLink = "chat.bsky.convo.defs#systemMessageDataEnableJoinLink"
    }
}
