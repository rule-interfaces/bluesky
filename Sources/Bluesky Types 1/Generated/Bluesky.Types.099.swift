public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoSyncListHostsHost: Hashable, Sendable, JSON.Coded {
        public var hostname: String
        public var seq: Int64?
        @Named("accountCount")
        public var accountCount: Int64?
        public var status: Bluesky.ComAtprotoSyncListHostsHost.Status?

        public init(hostname: String, seq: Int64? = nil, accountCount: Int64? = nil, status: Bluesky.ComAtprotoSyncListHostsHost.Status? = nil) {
            self.hostname = hostname
            self.seq = seq
            self.accountCount = accountCount
            self.status = status
        }
    }
}

extension Bluesky.ComAtprotoSyncListHostsHost.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "idle": .idle
            case "offline": .offline
            case "throttled": .throttled
            case "banned": .banned
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .idle: "idle"
        case .offline: "offline"
        case .throttled: "throttled"
        case .banned: "banned"
        case .other(let value): value
        }
    }
}

extension Bluesky.ComAtprotoSyncListHostsHost {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case idle
        case offline
        case throttled
        case banned
        case other(String)
    }
}
