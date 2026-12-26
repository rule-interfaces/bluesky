public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsLogAcceptConvo: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ChatBskyConvoDefsLogAcceptConvo.TypeValue
        public var rev: String
        @Named("convoId")
        public var convoId: String

        public init(rev: String, convoId: String) {
            self.rev = rev
            self.convoId = convoId
            self.type = .chatBskyConvoDefsLogAcceptConvo
        }

        private init(type: Bluesky.ChatBskyConvoDefsLogAcceptConvo.TypeValue, rev: String, convoId: String) {
            self.type = type
            self.rev = rev
            self.convoId = convoId
        }
    }
}

extension Bluesky.ChatBskyConvoDefsLogAcceptConvo.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ChatBskyConvoDefsLogAcceptConvo {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatBskyConvoDefsLogAcceptConvo = "chat.bsky.convo.defs#logAcceptConvo"
    }
}
