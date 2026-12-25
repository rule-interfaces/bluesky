import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsAgeAssurancePurgeEvent: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var comment: String

        public init(type: String, comment: String) {
            self.type = type
            self.comment = comment
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsRevokeAccountCredentialsEvent: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var comment: String

        public init(type: String, comment: String) {
            self.type = type
            self.comment = comment
        }
    }
}
