public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoSyncListReposRepo: Hashable, Sendable, JSON.Coded {
        public var did: String
        public var head: String
        public var rev: String
        public var active: Bool?
        public var status: Bluesky.ComAtprotoSyncListReposRepo.Status?

        public init(did: String, head: String, rev: String, active: Bool? = nil, status: Bluesky.ComAtprotoSyncListReposRepo.Status? = nil) {
            self.did = did
            self.head = head
            self.rev = rev
            self.active = active
            self.status = status
        }
    }
}

extension Bluesky.ComAtprotoSyncListReposRepo {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case takendown
        case suspended
        case deleted
        case deactivated
        case desynchronized
        case throttled
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "takendown": .takendown
                case "suspended": .suspended
                case "deleted": .deleted
                case "deactivated": .deactivated
                case "desynchronized": .desynchronized
                case "throttled": .throttled
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .takendown: "takendown"
            case .suspended: "suspended"
            case .deleted: "deleted"
            case .deactivated: "deactivated"
            case .desynchronized: "desynchronized"
            case .throttled: "throttled"
            case .other(let value): value
            }
        }
    }
}
