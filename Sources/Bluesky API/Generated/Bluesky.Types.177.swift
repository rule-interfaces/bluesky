import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsAgeAssuranceEvent: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        @Named("createdAt")
        public var createdAt: String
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
            type: String,
            createdAt: String,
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

extension Bluesky.ToolsOzoneModerationDefsAgeAssuranceEvent {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case unknown
        case pending
        case assured
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "unknown": .unknown
                case "pending": .pending
                case "assured": .assured
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .unknown: "unknown"
            case .pending: "pending"
            case .assured: "assured"
            case .other(let value): value
            }
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsAgeAssuranceEvent {
    public enum Access: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case unknown
        case none
        case safe
        case full
        case other(String)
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
        public var rawValue: String {
            switch self {
            case .unknown: "unknown"
            case .none: "none"
            case .safe: "safe"
            case .full: "full"
            case .other(let value): value
            }
        }
    }
}
