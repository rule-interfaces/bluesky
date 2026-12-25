import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsSystemMessageDataEditGroup: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        @Named("oldName")
        public var oldName: String?
        @Named("newName")
        public var newName: String?

        public init(type: String, oldName: String? = nil, newName: String? = nil) {
            self.type = type
            self.oldName = oldName
            self.newName = newName
        }
    }
}
