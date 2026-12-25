import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsConvoView: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var did: String
        @Named("convoId")
        public var convoId: String

        public init(type: String, did: String, convoId: String) {
            self.type = type
            self.did = did
            self.convoId = convoId
        }
    }
}
