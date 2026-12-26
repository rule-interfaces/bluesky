public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoSpaceApplyWritesCreate: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ComAtprotoSpaceApplyWritesCreate.TypeValue
        public var collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>
        public var value: JSON
        public var rkey: Coder::Coder.Text<Bluesky.ATProtocol.Record.Key>?

        public init(collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>, value: JSON, rkey: Coder::Coder.Text<Bluesky.ATProtocol.Record.Key>? = nil) {
            self.collection = collection
            self.value = value
            self.rkey = rkey
            self.type = .comAtprotoSpaceApplyWritesCreate
        }

        private init(
            type: Bluesky.ComAtprotoSpaceApplyWritesCreate.TypeValue,
            collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>,
            value: JSON,
            rkey: Coder::Coder.Text<Bluesky.ATProtocol.Record.Key>?
        ) {
            self.type = type
            self.collection = collection
            self.value = value
            self.rkey = rkey
        }
    }
}

extension Bluesky.ComAtprotoSpaceApplyWritesCreate.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ComAtprotoSpaceApplyWritesCreate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case comAtprotoSpaceApplyWritesCreate = "com.atproto.space.applyWrites#create"
    }
}
