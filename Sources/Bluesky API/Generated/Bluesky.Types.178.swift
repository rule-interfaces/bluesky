import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsAgeAssuranceOverrideEvent: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var status: Bluesky.ToolsOzoneModerationDefsAgeAssuranceOverrideEvent.Status
        public var comment: String
        public var access: Bluesky.ToolsOzoneModerationDefsAgeAssuranceOverrideEvent.Access?

        public init(
            type: String,
            status: Bluesky.ToolsOzoneModerationDefsAgeAssuranceOverrideEvent.Status,
            comment: String,
            access: Bluesky.ToolsOzoneModerationDefsAgeAssuranceOverrideEvent.Access? = nil
        ) {
            self.type = type
            self.status = status
            self.comment = comment
            self.access = access
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsAgeAssuranceOverrideEvent {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case assured
        case reset
        case blocked
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "assured": .assured
                case "reset": .reset
                case "blocked": .blocked
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .assured: "assured"
            case .reset: "reset"
            case .blocked: "blocked"
            case .other(let value): value
            }
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsAgeAssuranceOverrideEvent {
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
