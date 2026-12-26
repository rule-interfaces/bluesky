public import Bluesky
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyAgeassuranceDefsState: Hashable, Sendable, JSON.Coded {
        public var status: Bluesky.AppBskyAgeassuranceDefsState.Status
        public var access: Bluesky.AppBskyAgeassuranceDefsState.Access
        @Named("lastInitiatedAt")
        public var lastInitiatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(status: Bluesky.AppBskyAgeassuranceDefsState.Status, access: Bluesky.AppBskyAgeassuranceDefsState.Access, lastInitiatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.status = status
            self.access = access
            self.lastInitiatedAt = lastInitiatedAt
        }
    }
}

extension Bluesky.AppBskyAgeassuranceDefsState.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unknown": .unknown
            case "pending": .pending
            case "assured": .assured
            case "blocked": .blocked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknown: "unknown"
        case .pending: "pending"
        case .assured: "assured"
        case .blocked: "blocked"
        case .other(let value): value
        }
    }
}

extension Bluesky.AppBskyAgeassuranceDefsState.Access {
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

extension Bluesky.AppBskyAgeassuranceDefsState {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case pending
        case assured
        case blocked
        case other(String)
    }
}

extension Bluesky.AppBskyAgeassuranceDefsState {
    public enum Access: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case none
        case safe
        case full
        case other(String)
    }
}
