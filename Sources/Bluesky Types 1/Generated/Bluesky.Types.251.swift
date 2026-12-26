public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneInboxDefsStandingRef: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ToolsOzoneInboxDefsStandingRef.TypeValue
        public var standing: Bluesky.ToolsOzoneInboxDefsStandingRef.Standing
        @Named("previousStanding")
        public var previousStanding: Bluesky.ToolsOzoneInboxDefsStandingRef.PreviousStanding?

        public init(standing: Bluesky.ToolsOzoneInboxDefsStandingRef.Standing, previousStanding: Bluesky.ToolsOzoneInboxDefsStandingRef.PreviousStanding? = nil) {
            self.standing = standing
            self.previousStanding = previousStanding
            self.type = .toolsOzoneInboxDefsStandingRef
        }

        private init(
            type: Bluesky.ToolsOzoneInboxDefsStandingRef.TypeValue,
            standing: Bluesky.ToolsOzoneInboxDefsStandingRef.Standing,
            previousStanding: Bluesky.ToolsOzoneInboxDefsStandingRef.PreviousStanding?
        ) {
            self.type = type
            self.standing = standing
            self.previousStanding = previousStanding
        }
    }
}

extension Bluesky.ToolsOzoneInboxDefsStandingRef.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ToolsOzoneInboxDefsStandingRef.Standing {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "good": .good
            case "warning": .warning
            case "atRisk": .atRisk
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .good: "good"
        case .warning: "warning"
        case .atRisk: "atRisk"
        case .other(let value): value
        }
    }
}

extension Bluesky.ToolsOzoneInboxDefsStandingRef.PreviousStanding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "good": .good
            case "warning": .warning
            case "atRisk": .atRisk
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .good: "good"
        case .warning: "warning"
        case .atRisk: "atRisk"
        case .other(let value): value
        }
    }
}

extension Bluesky.ToolsOzoneInboxDefsStandingRef {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolsOzoneInboxDefsStandingRef = "tools.ozone.inbox.defs#standingRef"
    }
}

extension Bluesky.ToolsOzoneInboxDefsStandingRef {
    public enum Standing: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case good
        case warning
        case atRisk
        case other(String)
    }
}

extension Bluesky.ToolsOzoneInboxDefsStandingRef {
    public enum PreviousStanding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case good
        case warning
        case atRisk
        case other(String)
    }
}
