public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsVideoDetails: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ToolsOzoneModerationDefsVideoDetails.TypeValue
        public var width: Int64
        public var height: Int64
        public var length: Int64

        public init(width: Int64, height: Int64, length: Int64) {
            self.width = width
            self.height = height
            self.length = length
            self.type = .toolsOzoneModerationDefsVideoDetails
        }

        private init(type: Bluesky.ToolsOzoneModerationDefsVideoDetails.TypeValue, width: Int64, height: Int64, length: Int64) {
            self.type = type
            self.width = width
            self.height = height
            self.length = length
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsVideoDetails.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ToolsOzoneModerationDefsVideoDetails {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolsOzoneModerationDefsVideoDetails = "tools.ozone.moderation.defs#videoDetails"
    }
}
