public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsModEventTag: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ToolsOzoneModerationDefsModEventTag.TypeValue
        public var add: [String]
        public var remove: [String]
        public var comment: String?
        @Named("durationInHours")
        public var durationInHours: Int64?

        public init(add: [String], remove: [String], comment: String? = nil, durationInHours: Int64? = nil) {
            self.add = add
            self.remove = remove
            self.comment = comment
            self.durationInHours = durationInHours
            self.type = .toolsOzoneModerationDefsModEventTag
        }

        private init(type: Bluesky.ToolsOzoneModerationDefsModEventTag.TypeValue, add: [String], remove: [String], comment: String?, durationInHours: Int64?) {
            self.type = type
            self.add = add
            self.remove = remove
            self.comment = comment
            self.durationInHours = durationInHours
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsModEventTag.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ToolsOzoneModerationDefsModEventTag {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolsOzoneModerationDefsModEventTag = "tools.ozone.moderation.defs#modEventTag"
    }
}
