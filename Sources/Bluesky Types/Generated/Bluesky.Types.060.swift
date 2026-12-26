public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsLogAddMember: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ChatBskyConvoDefsLogAddMember.TypeValue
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
            self.type = .chatBskyConvoDefsLogAddMember
        }

        private init(
            type: Bluesky.ChatBskyConvoDefsLogAddMember.TypeValue,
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

extension Bluesky.ChatBskyConvoDefsLogAddMember.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ChatBskyConvoDefsLogAddMember {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatBskyConvoDefsLogAddMember = "chat.bsky.convo.defs#logAddMember"
    }
}
