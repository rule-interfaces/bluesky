public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsSystemMessageDataMemberLeave: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ChatBskyConvoDefsSystemMessageDataMemberLeave.TypeValue
        public var member: Bluesky.ChatBskyConvoDefsSystemMessageReferredUser

        public init(member: Bluesky.ChatBskyConvoDefsSystemMessageReferredUser) {
            self.member = member
            self.type = .chatBskyConvoDefsSystemMessageDataMemberLeave
        }

        private init(type: Bluesky.ChatBskyConvoDefsSystemMessageDataMemberLeave.TypeValue, member: Bluesky.ChatBskyConvoDefsSystemMessageReferredUser) {
            self.type = type
            self.member = member
        }
    }
}

extension Bluesky.ChatBskyConvoDefsSystemMessageDataMemberLeave.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ChatBskyConvoDefsSystemMessageDataMemberLeave {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatBskyConvoDefsSystemMessageDataMemberLeave = "chat.bsky.convo.defs#systemMessageDataMemberLeave"
    }
}
