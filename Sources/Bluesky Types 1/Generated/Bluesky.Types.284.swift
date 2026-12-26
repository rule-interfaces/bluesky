public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyDraftDefsDraftEmbedImage: Hashable, Sendable, JSON.Coded {
        @Named("localRef")
        public var localRef: Bluesky.AppBskyDraftDefsDraftEmbedLocalRef
        public var alt: String?

        public init(localRef: Bluesky.AppBskyDraftDefsDraftEmbedLocalRef, alt: String? = nil) {
            self.localRef = localRef
            self.alt = alt
        }
    }
}
