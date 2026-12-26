public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsModEventAcknowledge: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ToolsOzoneModerationDefsModEventAcknowledge.TypeValue
        public var comment: String?
        @Named("acknowledgeAccountSubjects")
        public var acknowledgeAccountSubjects: Bool?

        public init(comment: String? = nil, acknowledgeAccountSubjects: Bool? = nil) {
            self.comment = comment
            self.acknowledgeAccountSubjects = acknowledgeAccountSubjects
            self.type = .toolsOzoneModerationDefsModEventAcknowledge
        }

        private init(type: Bluesky.ToolsOzoneModerationDefsModEventAcknowledge.TypeValue, comment: String?, acknowledgeAccountSubjects: Bool?) {
            self.type = type
            self.comment = comment
            self.acknowledgeAccountSubjects = acknowledgeAccountSubjects
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsModEventAcknowledge.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ToolsOzoneModerationDefsModEventAcknowledge {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolsOzoneModerationDefsModEventAcknowledge = "tools.ozone.moderation.defs#modEventAcknowledge"
    }
}
