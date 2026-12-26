public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyDraftDefsDraftEmbedVideo: Hashable, Sendable, JSON.Coded {
        @Named("localRef")
        public var localRef: Bluesky.AppBskyDraftDefsDraftEmbedLocalRef
        public var alt: String?
        public var captions: [Bluesky.AppBskyDraftDefsDraftEmbedCaption]?

        public init(localRef: Bluesky.AppBskyDraftDefsDraftEmbedLocalRef, alt: String? = nil, captions: [Bluesky.AppBskyDraftDefsDraftEmbedCaption]? = nil) {
            self.localRef = localRef
            self.alt = alt
            self.captions = captions
        }
    }
}
