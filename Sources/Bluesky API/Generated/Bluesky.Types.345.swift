public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneInboxGetReportAccountStatus: Hashable, Sendable, JSON.Coded {
        public var enforcement: Bluesky.ToolsOzoneInboxGetReportAccountStatus.Enforcement
        public var hosting: Bluesky.ToolsOzoneInboxGetReportAccountStatus.Hosting?

        public init(enforcement: Bluesky.ToolsOzoneInboxGetReportAccountStatus.Enforcement, hosting: Bluesky.ToolsOzoneInboxGetReportAccountStatus.Hosting? = nil) {
            self.enforcement = enforcement
            self.hosting = hosting
        }
    }
}

extension Bluesky.ToolsOzoneInboxGetReportAccountStatus {
    public enum Enforcement: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case none
        case suspended
        case takendown
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "none": .none
                case "suspended": .suspended
                case "takendown": .takendown
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .none: "none"
            case .suspended: "suspended"
            case .takendown: "takendown"
            case .other(let value): value
            }
        }
    }
}

extension Bluesky.ToolsOzoneInboxGetReportAccountStatus {
    public enum Hosting: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case active
        case deleted
        case deactivated
        case suspended
        case takendown
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "active": .active
                case "deleted": .deleted
                case "deactivated": .deactivated
                case "suspended": .suspended
                case "takendown": .takendown
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .active: "active"
            case .deleted: "deleted"
            case .deactivated: "deactivated"
            case .suspended: "suspended"
            case .takendown: "takendown"
            case .other(let value): value
            }
        }
    }
}
