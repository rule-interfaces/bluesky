public import Bluesky
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneInboxDefsAppealView: Hashable, Sendable, JSON.Coded {
        public var state: Bluesky.ToolsOzoneInboxDefsAppealView.State
        @Named("appealedAt")
        public var appealedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("resolvedAt")
        public var resolvedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var outcome: Bluesky.ToolsOzoneInboxDefsAppealView.Outcome?
        @Named("appealedAction")
        public var appealedAction: Bluesky.ToolsOzoneInboxDefsAppealView.AppealedAction?
        @Named("resolutionAction")
        public var resolutionAction: Bluesky.ToolsOzoneInboxDefsAppealView.ResolutionAction?
        @Named("appealableUntil")
        public var appealableUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            state: Bluesky.ToolsOzoneInboxDefsAppealView.State,
            appealedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            resolvedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            outcome: Bluesky.ToolsOzoneInboxDefsAppealView.Outcome? = nil,
            appealedAction: Bluesky.ToolsOzoneInboxDefsAppealView.AppealedAction? = nil,
            resolutionAction: Bluesky.ToolsOzoneInboxDefsAppealView.ResolutionAction? = nil,
            appealableUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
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

extension Bluesky.ToolsOzoneInboxDefsAppealView.State {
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

    public var rawValue: String { description }

    public var description: String {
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

extension Bluesky.ToolsOzoneInboxDefsAppealView.Outcome {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "approved": .approved
            case "denied": .denied
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "approved"
        case .denied: "denied"
        case .other(let value): value
        }
    }
}

extension Bluesky.ToolsOzoneInboxDefsAppealView.AppealedAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "takedown": .takedown
            case "label": .label
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .takedown: "takedown"
        case .label: "label"
        case .other(let value): value
        }
    }
}

extension Bluesky.ToolsOzoneInboxDefsAppealView.ResolutionAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "takedownReversed": .takedownReversed
            case "labelRemoved": .labelRemoved
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .takedownReversed: "takedownReversed"
        case .labelRemoved: "labelRemoved"
        case .other(let value): value
        }
    }
}

extension Bluesky.ToolsOzoneInboxDefsAppealView {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case pending
        case resolved
        case superseded
        case expired
        case other(String)
    }
}

extension Bluesky.ToolsOzoneInboxDefsAppealView {
    public enum Outcome: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case denied
        case other(String)
    }
}

extension Bluesky.ToolsOzoneInboxDefsAppealView {
    public enum AppealedAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case takedown
        case label
        case other(String)
    }
}

extension Bluesky.ToolsOzoneInboxDefsAppealView {
    public enum ResolutionAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case takedownReversed
        case labelRemoved
        case other(String)
    }
}
