public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsModEventDivert: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ToolsOzoneModerationDefsModEventDivert.TypeValue
        public var comment: String?

        public init(comment: String? = nil) {
            self.comment = comment
            self.type = .toolsOzoneModerationDefsModEventDivert
        }

        private init(type: Bluesky.ToolsOzoneModerationDefsModEventDivert.TypeValue, comment: String?) {
            self.type = type
            self.comment = comment
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsModEventDivert.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ToolsOzoneModerationDefsModEventDivert {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolsOzoneModerationDefsModEventDivert = "tools.ozone.moderation.defs#modEventDivert"
    }
}
