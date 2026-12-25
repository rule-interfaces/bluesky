import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsModEventTakedown: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var comment: String?
        @Named("durationInHours")
        public var durationInHours: Int64?
        @Named("acknowledgeAccountSubjects")
        public var acknowledgeAccountSubjects: Bool?
        public var policies: [String]?
        @Named("severityLevel")
        public var severityLevel: String?
        @Named("targetServices")
        public var targetServices: [Bluesky.ToolsOzoneModerationDefsModEventTakedown.TargetServices]?
        @Named("strikeCount")
        public var strikeCount: Int64?
        @Named("strikeExpiresAt")
        public var strikeExpiresAt: String?

        public init(
            type: String,
            comment: String? = nil,
            durationInHours: Int64? = nil,
            acknowledgeAccountSubjects: Bool? = nil,
            policies: [String]? = nil,
            severityLevel: String? = nil,
            targetServices: [Bluesky.ToolsOzoneModerationDefsModEventTakedown.TargetServices]? = nil,
            strikeCount: Int64? = nil,
            strikeExpiresAt: String? = nil
        ) {
            self.type = type
            self.comment = comment
            self.durationInHours = durationInHours
            self.acknowledgeAccountSubjects = acknowledgeAccountSubjects
            self.policies = policies
            self.severityLevel = severityLevel
            self.targetServices = targetServices
            self.strikeCount = strikeCount
            self.strikeExpiresAt = strikeExpiresAt
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsModEventTakedown {
    public enum TargetServices: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case appview
        case pds
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "appview": .appview
                case "pds": .pds
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .appview: "appview"
            case .pds: "pds"
            case .other(let value): value
            }
        }
    }
}
