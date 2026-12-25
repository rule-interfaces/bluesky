import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsSystemMessageDataMemberLeave: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var member: Bluesky.ChatBskyConvoDefsSystemMessageReferredUser

        public init(type: String, member: Bluesky.ChatBskyConvoDefsSystemMessageReferredUser) {
            self.type = type
            self.member = member
        }
    }
}
