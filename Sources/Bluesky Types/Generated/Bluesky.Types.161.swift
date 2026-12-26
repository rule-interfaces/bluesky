public import Bluesky
public import Bluesky_Types_1
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyDraftDefsDraftEmbedGallery: Hashable, Sendable, JSON.Coded {
        public var items: [Bluesky.AppBskyDraftDefsDraftEmbedImageMember]

        public init(items: [Bluesky.AppBskyDraftDefsDraftEmbedImageMember]) {
            self.items = items
        }
    }
}
