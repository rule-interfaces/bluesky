public import Bluesky
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyUnspeccedDefsAgeAssuranceState: Hashable, Sendable, JSON.Coded {
        public var status: Bluesky.AppBskyUnspeccedDefsAgeAssuranceState.Status
        @Named("lastInitiatedAt")
        public var lastInitiatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(status: Bluesky.AppBskyUnspeccedDefsAgeAssuranceState.Status, lastInitiatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.status = status
            self.lastInitiatedAt = lastInitiatedAt
        }
    }
}

extension Bluesky.AppBskyUnspeccedDefsAgeAssuranceState.Status {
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

extension Bluesky.AppBskyUnspeccedDefsAgeAssuranceState {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case pending
        case assured
        case blocked
        case other(String)
    }
}
