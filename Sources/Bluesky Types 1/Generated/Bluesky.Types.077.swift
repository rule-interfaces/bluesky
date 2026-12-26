public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Blob: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.Blob.TypeValue
        public var ref: Bluesky.Blob.Ref
        @Named("mimeType")
        public var mimeType: String
        public var size: Int64

        public init(ref: Bluesky.Blob.Ref, mimeType: String, size: Int64) {
            self.ref = ref
            self.mimeType = mimeType
            self.size = size
            self.type = .blob
        }

        private init(type: Bluesky.Blob.TypeValue, ref: Bluesky.Blob.Ref, mimeType: String, size: Int64) {
            self.type = type
            self.ref = ref
            self.mimeType = mimeType
            self.size = size
        }
    }
}

extension Bluesky.Blob.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.Blob {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blob
    }
}

extension Bluesky.Blob {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ref: Hashable, Sendable, JSON.Coded {
        @Named("$link")
        public var link: Coder::Coder.Text<Bluesky.ATProtocol.CID>

        public init(link: Coder::Coder.Text<Bluesky.ATProtocol.CID>) {
            self.link = link
        }
    }
}
