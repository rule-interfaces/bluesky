import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsSystemMessageDataRemoveMember: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var member: Bluesky.ChatBskyConvoDefsSystemMessageReferredUser
        @Named("removedBy")
        public var removedBy: Bluesky.ChatBskyConvoDefsSystemMessageReferredUser

        public init(type: String, member: Bluesky.ChatBskyConvoDefsSystemMessageReferredUser, removedBy: Bluesky.ChatBskyConvoDefsSystemMessageReferredUser) {
            self.type = type
            self.member = member
            self.removedBy = removedBy
        }
    }
}
