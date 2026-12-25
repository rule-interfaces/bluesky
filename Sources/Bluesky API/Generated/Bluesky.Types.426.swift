import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyEmbedVideoCaption: Hashable, Sendable, JSON.Coded {
        public var lang: String
        public var file: Bluesky.AppBskyEmbedVideoCaption.File

        public init(lang: String, file: Bluesky.AppBskyEmbedVideoCaption.File) {
            self.lang = lang
            self.file = file
        }
    }
}

extension Bluesky.AppBskyEmbedVideoCaption.File {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ref: Hashable, Sendable, JSON.Coded {
        @Named("$link")
        public var link: String

        public init(link: String) {
            self.link = link
        }
    }
}

extension Bluesky.AppBskyEmbedVideoCaption {
    @Coded(keys: .snake, nulls: .omitted)
    public struct File: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var ref: Bluesky.AppBskyEmbedVideoCaption.File.Ref
        @Named("mimeType")
        public var mimeType: String
        public var size: Int64

        public init(type: String, ref: Bluesky.AppBskyEmbedVideoCaption.File.Ref, mimeType: String, size: Int64) {
            self.type = type
            self.ref = ref
            self.mimeType = mimeType
            self.size = size
        }
    }
}
