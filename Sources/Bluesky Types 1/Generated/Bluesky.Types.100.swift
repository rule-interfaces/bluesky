public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
public import JSON
public import JSON_Macros
public import W3C_DID
import W3C_DID_JSON

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoSyncListReposRepo: Hashable, Sendable, JSON.Coded {
        public var did: Coder::Coder.Text<W3C.DID>
        public var head: Coder::Coder.Text<Bluesky.ATProtocol.CID>
        public var rev: Coder::Coder.Text<Bluesky.ATProtocol.TID>
        public var active: Bool?
        public var status: Bluesky.ComAtprotoSyncListReposRepo.Status?

        public init(
            did: Coder::Coder.Text<W3C.DID>,
            head: Coder::Coder.Text<Bluesky.ATProtocol.CID>,
            rev: Coder::Coder.Text<Bluesky.ATProtocol.TID>,
            active: Bool? = nil,
            status: Bluesky.ComAtprotoSyncListReposRepo.Status? = nil
        ) {
            self.did = did
            self.head = head
            self.rev = rev
            self.active = active
            self.status = status
        }
    }
}

extension Bluesky.ComAtprotoSyncListReposRepo.Status {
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

    public var rawValue: String { description }

    public var description: String {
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

extension Bluesky.ComAtprotoSyncListReposRepo {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case takendown
        case suspended
        case deleted
        case deactivated
        case desynchronized
        case throttled
        case other(String)
    }
}
