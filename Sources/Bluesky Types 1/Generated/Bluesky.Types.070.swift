public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoRepoApplyWritesDelete: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ComAtprotoRepoApplyWritesDelete.TypeValue
        public var collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>
        public var rkey: Coder::Coder.Text<Bluesky.ATProtocol.Record.Key>

        public init(collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>, rkey: Coder::Coder.Text<Bluesky.ATProtocol.Record.Key>) {
            self.collection = collection
            self.rkey = rkey
            self.type = .comAtprotoRepoApplyWritesDelete
        }

        private init(type: Bluesky.ComAtprotoRepoApplyWritesDelete.TypeValue, collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>, rkey: Coder::Coder.Text<Bluesky.ATProtocol.Record.Key>) {
            self.type = type
            self.collection = collection
            self.rkey = rkey
        }
    }
}

extension Bluesky.ComAtprotoRepoApplyWritesDelete.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ComAtprotoRepoApplyWritesDelete {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case comAtprotoRepoApplyWritesDelete = "com.atproto.repo.applyWrites#delete"
    }
}
