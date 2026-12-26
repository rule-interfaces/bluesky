public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsAgeAssuranceOverrideEvent: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ToolsOzoneModerationDefsAgeAssuranceOverrideEvent.TypeValue
        public var status: Bluesky.ToolsOzoneModerationDefsAgeAssuranceOverrideEvent.Status
        public var comment: String
        public var access: Bluesky.ToolsOzoneModerationDefsAgeAssuranceOverrideEvent.Access?

        public init(status: Bluesky.ToolsOzoneModerationDefsAgeAssuranceOverrideEvent.Status, comment: String, access: Bluesky.ToolsOzoneModerationDefsAgeAssuranceOverrideEvent.Access? = nil) {
            self.status = status
            self.comment = comment
            self.access = access
            self.type = .toolsOzoneModerationDefsAgeAssuranceOverrideEvent
        }

        private init(
            type: Bluesky.ToolsOzoneModerationDefsAgeAssuranceOverrideEvent.TypeValue,
            status: Bluesky.ToolsOzoneModerationDefsAgeAssuranceOverrideEvent.Status,
            comment: String,
            access: Bluesky.ToolsOzoneModerationDefsAgeAssuranceOverrideEvent.Access?
        ) {
            self.type = type
            self.status = status
            self.comment = comment
            self.access = access
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsAgeAssuranceOverrideEvent.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ToolsOzoneModerationDefsAgeAssuranceOverrideEvent.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "assured": .assured
            case "reset": .reset
            case "blocked": .blocked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .assured: "assured"
        case .reset: "reset"
        case .blocked: "blocked"
        case .other(let value): value
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsAgeAssuranceOverrideEvent.Access {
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

extension Bluesky.ToolsOzoneModerationDefsAgeAssuranceOverrideEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolsOzoneModerationDefsAgeAssuranceOverrideEvent = "tools.ozone.moderation.defs#ageAssuranceOverrideEvent"
    }
}

extension Bluesky.ToolsOzoneModerationDefsAgeAssuranceOverrideEvent {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case assured
        case reset
        case blocked
        case other(String)
    }
}

extension Bluesky.ToolsOzoneModerationDefsAgeAssuranceOverrideEvent {
    public enum Access: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case none
        case safe
        case full
        case other(String)
    }
}
