public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyEmbedJoinLink: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ChatBskyEmbedJoinLink.TypeValue
        public var code: String

        public init(code: String) {
            self.code = code
            self.type = .chatBskyEmbedJoinLink
        }

        private init(type: Bluesky.ChatBskyEmbedJoinLink.TypeValue, code: String) {
            self.type = type
            self.code = code
        }
    }
}

extension Bluesky.ChatBskyEmbedJoinLink.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ChatBskyEmbedJoinLink {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatBskyEmbedJoinLink = "chat.bsky.embed.joinLink"
    }
}
