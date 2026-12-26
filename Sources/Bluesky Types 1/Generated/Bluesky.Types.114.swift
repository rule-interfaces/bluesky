public import Bluesky
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsModEventTakedown: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ToolsOzoneModerationDefsModEventTakedown.TypeValue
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
        public var strikeExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            comment: String? = nil,
            durationInHours: Int64? = nil,
            acknowledgeAccountSubjects: Bool? = nil,
            policies: [String]? = nil,
            severityLevel: String? = nil,
            targetServices: [Bluesky.ToolsOzoneModerationDefsModEventTakedown.TargetServices]? = nil,
            strikeCount: Int64? = nil,
            strikeExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.comment = comment
            self.durationInHours = durationInHours
            self.acknowledgeAccountSubjects = acknowledgeAccountSubjects
            self.policies = policies
            self.severityLevel = severityLevel
            self.targetServices = targetServices
            self.strikeCount = strikeCount
            self.strikeExpiresAt = strikeExpiresAt
            self.type = .toolsOzoneModerationDefsModEventTakedown
        }

        private init(
            type: Bluesky.ToolsOzoneModerationDefsModEventTakedown.TypeValue,
            comment: String?,
            durationInHours: Int64?,
            acknowledgeAccountSubjects: Bool?,
            policies: [String]?,
            severityLevel: String?,
            targetServices: [Bluesky.ToolsOzoneModerationDefsModEventTakedown.TargetServices]?,
            strikeCount: Int64?,
            strikeExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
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

extension Bluesky.ToolsOzoneModerationDefsModEventTakedown.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ToolsOzoneModerationDefsModEventTakedown.TargetServices {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "appview": .appview
            case "pds": .pds
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .appview: "appview"
        case .pds: "pds"
        case .other(let value): value
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsModEventTakedown {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolsOzoneModerationDefsModEventTakedown = "tools.ozone.moderation.defs#modEventTakedown"
    }
}

extension Bluesky.ToolsOzoneModerationDefsModEventTakedown {
    public enum TargetServices: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case appview
        case pds
        case other(String)
    }
}
