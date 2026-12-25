import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneInboxDefsStandingRef: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var standing: Bluesky.ToolsOzoneInboxDefsStandingRef.Standing
        @Named("previousStanding")
        public var previousStanding: Bluesky.ToolsOzoneInboxDefsStandingRef.PreviousStanding?

        public init(type: String, standing: Bluesky.ToolsOzoneInboxDefsStandingRef.Standing, previousStanding: Bluesky.ToolsOzoneInboxDefsStandingRef.PreviousStanding? = nil) {
            self.type = type
            self.standing = standing
            self.previousStanding = previousStanding
        }
    }
}

extension Bluesky.ToolsOzoneInboxDefsStandingRef {
    public enum Standing: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case good
        case warning
        case atRisk
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "good": .good
                case "warning": .warning
                case "atRisk": .atRisk
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .good: "good"
            case .warning: "warning"
            case .atRisk: "atRisk"
            case .other(let value): value
            }
        }
    }
}

extension Bluesky.ToolsOzoneInboxDefsStandingRef {
    public enum PreviousStanding: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case good
        case warning
        case atRisk
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "good": .good
                case "warning": .warning
                case "atRisk": .atRisk
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .good: "good"
            case .warning: "warning"
            case .atRisk: "atRisk"
            case .other(let value): value
            }
        }
    }
}
