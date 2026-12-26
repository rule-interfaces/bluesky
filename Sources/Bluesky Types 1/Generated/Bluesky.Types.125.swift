public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsModEventResolveAppeal: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ToolsOzoneModerationDefsModEventResolveAppeal.TypeValue
        public var comment: String?

        public init(comment: String? = nil) {
            self.comment = comment
            self.type = .toolsOzoneModerationDefsModEventResolveAppeal
        }

        private init(type: Bluesky.ToolsOzoneModerationDefsModEventResolveAppeal.TypeValue, comment: String?) {
            self.type = type
            self.comment = comment
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsModEventResolveAppeal.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ToolsOzoneModerationDefsModEventResolveAppeal {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolsOzoneModerationDefsModEventResolveAppeal = "tools.ozone.moderation.defs#modEventResolveAppeal"
    }
}
