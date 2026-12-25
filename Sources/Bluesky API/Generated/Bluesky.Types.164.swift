import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsModEventAcknowledge: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var comment: String?
        @Named("acknowledgeAccountSubjects")
        public var acknowledgeAccountSubjects: Bool?

        public init(type: String, comment: String? = nil, acknowledgeAccountSubjects: Bool? = nil) {
            self.type = type
            self.comment = comment
            self.acknowledgeAccountSubjects = acknowledgeAccountSubjects
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsModEventEscalate: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var comment: String?

        public init(type: String, comment: String? = nil) {
            self.type = type
            self.comment = comment
        }
    }
}
