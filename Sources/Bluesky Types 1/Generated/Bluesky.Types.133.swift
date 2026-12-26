public import Bluesky
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsAgeAssuranceEvent: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ToolsOzoneModerationDefsAgeAssuranceEvent.TypeValue
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("attemptId")
        public var attemptId: String
        public var status: Bluesky.ToolsOzoneModerationDefsAgeAssuranceEvent.Status
        public var access: Bluesky.ToolsOzoneModerationDefsAgeAssuranceEvent.Access?
        @Named("countryCode")
        public var countryCode: String?
        @Named("regionCode")
        public var regionCode: String?
        @Named("initIp")
        public var initIp: String?
        @Named("initUa")
        public var initUa: String?
        @Named("completeIp")
        public var completeIp: String?
        @Named("completeUa")
        public var completeUa: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            attemptId: String,
            status: Bluesky.ToolsOzoneModerationDefsAgeAssuranceEvent.Status,
            access: Bluesky.ToolsOzoneModerationDefsAgeAssuranceEvent.Access? = nil,
            countryCode: String? = nil,
            regionCode: String? = nil,
            initIp: String? = nil,
            initUa: String? = nil,
            completeIp: String? = nil,
            completeUa: String? = nil
        ) {
            self.createdAt = createdAt
            self.attemptId = attemptId
            self.status = status
            self.access = access
            self.countryCode = countryCode
            self.regionCode = regionCode
            self.initIp = initIp
            self.initUa = initUa
            self.completeIp = completeIp
            self.completeUa = completeUa
            self.type = .toolsOzoneModerationDefsAgeAssuranceEvent
        }

        private init(
            type: Bluesky.ToolsOzoneModerationDefsAgeAssuranceEvent.TypeValue,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            attemptId: String,
            status: Bluesky.ToolsOzoneModerationDefsAgeAssuranceEvent.Status,
            access: Bluesky.ToolsOzoneModerationDefsAgeAssuranceEvent.Access?,
            countryCode: String?,
            regionCode: String?,
            initIp: String?,
            initUa: String?,
            completeIp: String?,
            completeUa: String?
        ) {
            self.type = type
            self.createdAt = createdAt
            self.attemptId = attemptId
            self.status = status
            self.access = access
            self.countryCode = countryCode
            self.regionCode = regionCode
            self.initIp = initIp
            self.initUa = initUa
            self.completeIp = completeIp
            self.completeUa = completeUa
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsAgeAssuranceEvent.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ToolsOzoneModerationDefsAgeAssuranceEvent.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unknown": .unknown
            case "pending": .pending
            case "assured": .assured
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknown: "unknown"
        case .pending: "pending"
        case .assured: "assured"
        case .other(let value): value
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsAgeAssuranceEvent.Access {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unknown": .unknown
            case "none": .none
            case "safe": .safe
            case "full": .full
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknown: "unknown"
        case .none: "none"
        case .safe: "safe"
        case .full: "full"
        case .other(let value): value
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsAgeAssuranceEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolsOzoneModerationDefsAgeAssuranceEvent = "tools.ozone.moderation.defs#ageAssuranceEvent"
    }
}

extension Bluesky.ToolsOzoneModerationDefsAgeAssuranceEvent {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case pending
        case assured
        case other(String)
    }
}

extension Bluesky.ToolsOzoneModerationDefsAgeAssuranceEvent {
    public enum Access: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case none
        case safe
        case full
        case other(String)
    }
}
