public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsSystemMessageDataEditJoinLink: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ChatBskyConvoDefsSystemMessageDataEditJoinLink.TypeValue

        public init() {
            self.type = .chatBskyConvoDefsSystemMessageDataEditJoinLink
        }

        private init(type: Bluesky.ChatBskyConvoDefsSystemMessageDataEditJoinLink.TypeValue) {
            self.type = type
        }
    }
}

extension Bluesky.ChatBskyConvoDefsSystemMessageDataEditJoinLink.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ChatBskyConvoDefsSystemMessageDataEditJoinLink {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatBskyConvoDefsSystemMessageDataEditJoinLink = "chat.bsky.convo.defs#systemMessageDataEditJoinLink"
    }
}
