import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsModEventResolveAppeal: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var comment: String?

        public init(type: String, comment: String? = nil) {
            self.type = type
            self.comment = comment
        }
    }
}
