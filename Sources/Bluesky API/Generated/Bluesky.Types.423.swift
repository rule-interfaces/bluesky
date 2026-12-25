import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsVideoDetails: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var width: Int64
        public var height: Int64
        public var length: Int64

        public init(type: String, width: Int64, height: Int64, length: Int64) {
            self.type = type
            self.width = width
            self.height = height
            self.length = length
        }
    }
}
