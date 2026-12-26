public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import IETF_RFC_5646
public import JSON
import JSON_IETF_RFC_5646
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyEmbedVideoCaption: Hashable, Sendable, JSON.Coded {
        public var lang: Coder::Coder.Text<IETF.RFC.`5646`.Tag>
        public var file: Bluesky.AppBskyEmbedVideoCaption.File

        public init(lang: Coder::Coder.Text<IETF.RFC.`5646`.Tag>, file: Bluesky.AppBskyEmbedVideoCaption.File) {
            self.lang = lang
            self.file = file
        }
    }
}

extension Bluesky.AppBskyEmbedVideoCaption.File.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyEmbedVideoCaption.File {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blob
    }
}

extension Bluesky.AppBskyEmbedVideoCaption.File {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ref: Hashable, Sendable, JSON.Coded {
        @Named("$link")
        public var link: Coder::Coder.Text<Bluesky.ATProtocol.CID>

        public init(link: Coder::Coder.Text<Bluesky.ATProtocol.CID>) {
            self.link = link
        }
    }
}

extension Bluesky.AppBskyEmbedVideoCaption {
    @Coded(keys: .snake, nulls: .omitted)
    public struct File: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyEmbedVideoCaption.File.TypeValue
        public var ref: Bluesky.AppBskyEmbedVideoCaption.File.Ref
        @Named("mimeType")
        public var mimeType: String
        public var size: Int64

        public init(ref: Bluesky.AppBskyEmbedVideoCaption.File.Ref, mimeType: String, size: Int64) {
            self.ref = ref
            self.mimeType = mimeType
            self.size = size
            self.type = .blob
        }

        private init(type: Bluesky.AppBskyEmbedVideoCaption.File.TypeValue, ref: Bluesky.AppBskyEmbedVideoCaption.File.Ref, mimeType: String, size: Int64) {
            self.type = type
            self.ref = ref
            self.mimeType = mimeType
            self.size = size
        }
    }
}
