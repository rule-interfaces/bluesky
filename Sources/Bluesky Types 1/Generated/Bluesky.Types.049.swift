public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsLogUnmuteConvo: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ChatBskyConvoDefsLogUnmuteConvo.TypeValue
        public var rev: String
        @Named("convoId")
        public var convoId: String

        public init(rev: String, convoId: String) {
            self.rev = rev
            self.convoId = convoId
            self.type = .chatBskyConvoDefsLogUnmuteConvo
        }

        private init(type: Bluesky.ChatBskyConvoDefsLogUnmuteConvo.TypeValue, rev: String, convoId: String) {
            self.type = type
            self.rev = rev
            self.convoId = convoId
        }
    }
}

extension Bluesky.ChatBskyConvoDefsLogUnmuteConvo.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ChatBskyConvoDefsLogUnmuteConvo {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatBskyConvoDefsLogUnmuteConvo = "chat.bsky.convo.defs#logUnmuteConvo"
    }
}
