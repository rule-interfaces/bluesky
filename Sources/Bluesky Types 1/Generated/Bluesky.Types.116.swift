public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsModEventEscalate: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ToolsOzoneModerationDefsModEventEscalate.TypeValue
        public var comment: String?

        public init(comment: String? = nil) {
            self.comment = comment
            self.type = .toolsOzoneModerationDefsModEventEscalate
        }

        private init(type: Bluesky.ToolsOzoneModerationDefsModEventEscalate.TypeValue, comment: String?) {
            self.type = type
            self.comment = comment
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsModEventEscalate.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ToolsOzoneModerationDefsModEventEscalate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolsOzoneModerationDefsModEventEscalate = "tools.ozone.moderation.defs#modEventEscalate"
    }
}
