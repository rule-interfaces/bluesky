public import Bluesky
public import JSON
public import JSON_Macros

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
