public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsSystemMessageDataRemoveMember: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ChatBskyConvoDefsSystemMessageDataRemoveMember.TypeValue
        public var member: Bluesky.ChatBskyConvoDefsSystemMessageReferredUser
        @Named("removedBy")
        public var removedBy: Bluesky.ChatBskyConvoDefsSystemMessageReferredUser

        public init(member: Bluesky.ChatBskyConvoDefsSystemMessageReferredUser, removedBy: Bluesky.ChatBskyConvoDefsSystemMessageReferredUser) {
            self.member = member
            self.removedBy = removedBy
            self.type = .chatBskyConvoDefsSystemMessageDataRemoveMember
        }

        private init(
            type: Bluesky.ChatBskyConvoDefsSystemMessageDataRemoveMember.TypeValue,
            member: Bluesky.ChatBskyConvoDefsSystemMessageReferredUser,
            removedBy: Bluesky.ChatBskyConvoDefsSystemMessageReferredUser
        ) {
            self.type = type
            self.member = member
            self.removedBy = removedBy
        }
    }
}

extension Bluesky.ChatBskyConvoDefsSystemMessageDataRemoveMember.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ChatBskyConvoDefsSystemMessageDataRemoveMember {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatBskyConvoDefsSystemMessageDataRemoveMember = "chat.bsky.convo.defs#systemMessageDataRemoveMember"
    }
}
