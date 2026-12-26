public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoSpaceApplyWritesUpdate: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ComAtprotoSpaceApplyWritesUpdate.TypeValue
        public var collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>
        public var rkey: Coder::Coder.Text<Bluesky.ATProtocol.Record.Key>
        public var value: JSON

        public init(collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>, rkey: Coder::Coder.Text<Bluesky.ATProtocol.Record.Key>, value: JSON) {
            self.collection = collection
            self.rkey = rkey
            self.value = value
            self.type = .comAtprotoSpaceApplyWritesUpdate
        }

        private init(
            type: Bluesky.ComAtprotoSpaceApplyWritesUpdate.TypeValue,
            collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>,
            rkey: Coder::Coder.Text<Bluesky.ATProtocol.Record.Key>,
            value: JSON
        ) {
            self.type = type
            self.collection = collection
            self.rkey = rkey
            self.value = value
        }
    }
}

extension Bluesky.ComAtprotoSpaceApplyWritesUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ComAtprotoSpaceApplyWritesUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case comAtprotoSpaceApplyWritesUpdate = "com.atproto.space.applyWrites#update"
    }
}
