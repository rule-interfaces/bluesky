import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsCancelScheduledTakedownEvent: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var comment: String?

        public init(type: String, comment: String? = nil) {
            self.type = type
            self.comment = comment
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsModTool: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var meta: JSON?

        public init(name: String, meta: JSON? = nil) {
            self.name = name
            self.meta = meta
        }
    }
}
