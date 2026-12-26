public import Bluesky
public import Coder
public import JSON
public import JSON_Macros
public import W3C_DID
import W3C_DID_JSON

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoMemberspaceDefsMember: Hashable, Sendable, JSON.Coded {
        public var did: Coder::Coder.Text<W3C.DID>
        public var read: Bool
        public var write: Bool

        public init(did: Coder::Coder.Text<W3C.DID>, read: Bool, write: Bool) {
            self.did = did
            self.read = read
            self.write = write
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoModerationCreateReportModTool: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var meta: JSON?

        public init(name: String, meta: JSON? = nil) {
            self.name = name
            self.meta = meta
        }
    }
}
