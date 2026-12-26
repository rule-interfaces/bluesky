public import Bluesky
public import Bluesky_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyDraftDefsDraftPost: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var labels: Bluesky.ComAtprotoLabelDefsSelfLabels?
        public var topic: Bluesky.AppBskyFeedPostTopic?
        @Named("embedImages")
        public var embedImages: [Bluesky.AppBskyDraftDefsDraftEmbedImage]?
        @Named("embedGallery")
        public var embedGallery: Bluesky.AppBskyDraftDefsDraftEmbedGallery?
        @Named("embedVideos")
        public var embedVideos: [Bluesky.AppBskyDraftDefsDraftEmbedVideo]?
        @Named("embedExternals")
        public var embedExternals: [Bluesky.AppBskyDraftDefsDraftEmbedExternal]?
        @Named("embedRecords")
        public var embedRecords: [Bluesky.AppBskyDraftDefsDraftEmbedRecord]?

        public init(
            text: String,
            labels: Bluesky.ComAtprotoLabelDefsSelfLabels? = nil,
            topic: Bluesky.AppBskyFeedPostTopic? = nil,
            embedImages: [Bluesky.AppBskyDraftDefsDraftEmbedImage]? = nil,
            embedGallery: Bluesky.AppBskyDraftDefsDraftEmbedGallery? = nil,
            embedVideos: [Bluesky.AppBskyDraftDefsDraftEmbedVideo]? = nil,
            embedExternals: [Bluesky.AppBskyDraftDefsDraftEmbedExternal]? = nil,
            embedRecords: [Bluesky.AppBskyDraftDefsDraftEmbedRecord]? = nil
        ) {
            self.text = text
            self.labels = labels
            self.topic = topic
            self.embedImages = embedImages
            self.embedGallery = embedGallery
            self.embedVideos = embedVideos
            self.embedExternals = embedExternals
            self.embedRecords = embedRecords
        }
    }
}
