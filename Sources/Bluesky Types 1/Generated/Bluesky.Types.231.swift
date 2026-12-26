public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsSystemMessageDataEditGroup: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ChatBskyConvoDefsSystemMessageDataEditGroup.TypeValue
        @Named("oldName")
        public var oldName: String?
        @Named("newName")
        public var newName: String?

        public init(oldName: String? = nil, newName: String? = nil) {
            self.oldName = oldName
            self.newName = newName
            self.type = .chatBskyConvoDefsSystemMessageDataEditGroup
        }

        private init(type: Bluesky.ChatBskyConvoDefsSystemMessageDataEditGroup.TypeValue, oldName: String?, newName: String?) {
            self.type = type
            self.oldName = oldName
            self.newName = newName
        }
    }
}

extension Bluesky.ChatBskyConvoDefsSystemMessageDataEditGroup.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ChatBskyConvoDefsSystemMessageDataEditGroup {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatBskyConvoDefsSystemMessageDataEditGroup = "chat.bsky.convo.defs#systemMessageDataEditGroup"
    }
}
