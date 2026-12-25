import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsRecordViewNotFound: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var uri: String

        public init(type: String, uri: String) {
            self.type = type
            self.uri = uri
        }
    }
}
