public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyEmbedExternalExternal: Hashable, Sendable, JSON.Coded {
        public var uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var title: String
        public var description: String
        public var thumb: Bluesky.AppBskyEmbedExternalExternal.Thumb?
        @Named("associatedRefs")
        public var associatedRefs: [Bluesky.ComAtprotoRepoStrongRef]?

        public init(
            uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            title: String,
            description: String,
            thumb: Bluesky.AppBskyEmbedExternalExternal.Thumb? = nil,
            associatedRefs: [Bluesky.ComAtprotoRepoStrongRef]? = nil
        ) {
            self.uri = uri
            self.title = title
            self.description = description
            self.thumb = thumb
            self.associatedRefs = associatedRefs
        }
    }
}

extension Bluesky.AppBskyEmbedExternalExternal.Thumb.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyEmbedExternalExternal.Thumb {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blob
    }
}

extension Bluesky.AppBskyEmbedExternalExternal.Thumb {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ref: Hashable, Sendable, JSON.Coded {
        @Named("$link")
        public var link: Coder::Coder.Text<Bluesky.ATProtocol.CID>

        public init(link: Coder::Coder.Text<Bluesky.ATProtocol.CID>) {
            self.link = link
        }
    }
}

extension Bluesky.AppBskyEmbedExternalExternal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Thumb: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyEmbedExternalExternal.Thumb.TypeValue
        public var ref: Bluesky.AppBskyEmbedExternalExternal.Thumb.Ref
        @Named("mimeType")
        public var mimeType: String
        public var size: Int64

        public init(ref: Bluesky.AppBskyEmbedExternalExternal.Thumb.Ref, mimeType: String, size: Int64) {
            self.ref = ref
            self.mimeType = mimeType
            self.size = size
            self.type = .blob
        }

        private init(type: Bluesky.AppBskyEmbedExternalExternal.Thumb.TypeValue, ref: Bluesky.AppBskyEmbedExternalExternal.Thumb.Ref, mimeType: String, size: Int64) {
            self.type = type
            self.ref = ref
            self.mimeType = mimeType
            self.size = size
        }
    }
}
