public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsModEventComment: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ToolsOzoneModerationDefsModEventComment.TypeValue
        public var comment: String?
        public var sticky: Bool?

        public init(comment: String? = nil, sticky: Bool? = nil) {
            self.comment = comment
            self.sticky = sticky
            self.type = .toolsOzoneModerationDefsModEventComment
        }

        private init(type: Bluesky.ToolsOzoneModerationDefsModEventComment.TypeValue, comment: String?, sticky: Bool?) {
            self.type = type
            self.comment = comment
            self.sticky = sticky
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsModEventComment.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ToolsOzoneModerationDefsModEventComment {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolsOzoneModerationDefsModEventComment = "tools.ozone.moderation.defs#modEventComment"
    }
}
