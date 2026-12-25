import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyEmbedExternalExternal: Hashable, Sendable, JSON.Coded {
        public var uri: String
        public var title: String
        public var description: String
        public var thumb: Bluesky.AppBskyEmbedExternalExternal.Thumb?
        @Named("associatedRefs")
        public var associatedRefs: [Bluesky.ComAtprotoRepoStrongRef]?

        public init(uri: String, title: String, description: String, thumb: Bluesky.AppBskyEmbedExternalExternal.Thumb? = nil, associatedRefs: [Bluesky.ComAtprotoRepoStrongRef]? = nil) {
            self.uri = uri
            self.title = title
            self.description = description
            self.thumb = thumb
            self.associatedRefs = associatedRefs
        }
    }
}

extension Bluesky.AppBskyEmbedExternalExternal.Thumb {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ref: Hashable, Sendable, JSON.Coded {
        @Named("$link")
        public var link: String

        public init(link: String) {
            self.link = link
        }
    }
}

extension Bluesky.AppBskyEmbedExternalExternal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Thumb: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var ref: Bluesky.AppBskyEmbedExternalExternal.Thumb.Ref
        @Named("mimeType")
        public var mimeType: String
        public var size: Int64

        public init(type: String, ref: Bluesky.AppBskyEmbedExternalExternal.Thumb.Ref, mimeType: String, size: Int64) {
            self.type = type
            self.ref = ref
            self.mimeType = mimeType
            self.size = size
        }
    }
}
