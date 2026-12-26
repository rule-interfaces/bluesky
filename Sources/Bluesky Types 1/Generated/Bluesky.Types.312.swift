public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsImageDetails: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ToolsOzoneModerationDefsImageDetails.TypeValue
        public var width: Int64
        public var height: Int64

        public init(width: Int64, height: Int64) {
            self.width = width
            self.height = height
            self.type = .toolsOzoneModerationDefsImageDetails
        }

        private init(type: Bluesky.ToolsOzoneModerationDefsImageDetails.TypeValue, width: Int64, height: Int64) {
            self.type = type
            self.width = width
            self.height = height
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsImageDetails.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ToolsOzoneModerationDefsImageDetails {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolsOzoneModerationDefsImageDetails = "tools.ozone.moderation.defs#imageDetails"
    }
}
