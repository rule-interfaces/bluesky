import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneInboxDefsAppealView: Hashable, Sendable, JSON.Coded {
        public var state: Bluesky.ToolsOzoneInboxDefsAppealView.State
        @Named("appealedAt")
        public var appealedAt: String?
        @Named("resolvedAt")
        public var resolvedAt: String?
        public var outcome: Bluesky.ToolsOzoneInboxDefsAppealView.Outcome?
        @Named("appealedAction")
        public var appealedAction: Bluesky.ToolsOzoneInboxDefsAppealView.AppealedAction?
        @Named("resolutionAction")
        public var resolutionAction: Bluesky.ToolsOzoneInboxDefsAppealView.ResolutionAction?
        @Named("appealableUntil")
        public var appealableUntil: String?

        public init(
            state: Bluesky.ToolsOzoneInboxDefsAppealView.State,
            appealedAt: String? = nil,
            resolvedAt: String? = nil,
            outcome: Bluesky.ToolsOzoneInboxDefsAppealView.Outcome? = nil,
            appealedAction: Bluesky.ToolsOzoneInboxDefsAppealView.AppealedAction? = nil,
            resolutionAction: Bluesky.ToolsOzoneInboxDefsAppealView.ResolutionAction? = nil,
            appealableUntil: String? = nil
        ) {
            self.state = state
            self.appealedAt = appealedAt
            self.resolvedAt = resolvedAt
            self.outcome = outcome
            self.appealedAction = appealedAction
            self.resolutionAction = resolutionAction
            self.appealableUntil = appealableUntil
        }
    }
}

extension Bluesky.ToolsOzoneInboxDefsAppealView {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case none
        case pending
        case resolved
        case superseded
        case expired
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "none": .none
                case "pending": .pending
                case "resolved": .resolved
                case "superseded": .superseded
                case "expired": .expired
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .none: "none"
            case .pending: "pending"
            case .resolved: "resolved"
            case .superseded: "superseded"
            case .expired: "expired"
            case .other(let value): value
            }
        }
    }
}

extension Bluesky.ToolsOzoneInboxDefsAppealView {
    public enum Outcome: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case approved
        case denied
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "approved": .approved
                case "denied": .denied
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .approved: "approved"
            case .denied: "denied"
            case .other(let value): value
            }
        }
    }
}

extension Bluesky.ToolsOzoneInboxDefsAppealView {
    public enum AppealedAction: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case takedown
        case label
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "takedown": .takedown
                case "label": .label
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .takedown: "takedown"
            case .label: "label"
            case .other(let value): value
            }
        }
    }
}

extension Bluesky.ToolsOzoneInboxDefsAppealView {
    public enum ResolutionAction: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case takedownReversed
        case labelRemoved
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "takedownReversed": .takedownReversed
                case "labelRemoved": .labelRemoved
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .takedownReversed: "takedownReversed"
            case .labelRemoved: "labelRemoved"
            case .other(let value): value
            }
        }
    }
}
