public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsLogUnlockConvo: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ChatBskyConvoDefsLogUnlockConvo.TypeValue
        public var rev: String
        @Named("convoId")
        public var convoId: String
        public var message: Bluesky.ChatBskyConvoDefsSystemMessageView
        @Named("relatedProfiles")
        public var relatedProfiles: [Bluesky.ChatBskyActorDefsProfileViewBasic]

        public init(rev: String, convoId: String, message: Bluesky.ChatBskyConvoDefsSystemMessageView, relatedProfiles: [Bluesky.ChatBskyActorDefsProfileViewBasic]) {
            self.rev = rev
            self.convoId = convoId
            self.message = message
            self.relatedProfiles = relatedProfiles
            self.type = .chatBskyConvoDefsLogUnlockConvo
        }

        private init(
            type: Bluesky.ChatBskyConvoDefsLogUnlockConvo.TypeValue,
            rev: String,
            convoId: String,
            message: Bluesky.ChatBskyConvoDefsSystemMessageView,
            relatedProfiles: [Bluesky.ChatBskyActorDefsProfileViewBasic]
        ) {
            self.type = type
            self.rev = rev
            self.convoId = convoId
            self.message = message
            self.relatedProfiles = relatedProfiles
        }
    }
}

extension Bluesky.ChatBskyConvoDefsLogUnlockConvo.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ChatBskyConvoDefsLogUnlockConvo {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatBskyConvoDefsLogUnlockConvo = "chat.bsky.convo.defs#logUnlockConvo"
    }
}
