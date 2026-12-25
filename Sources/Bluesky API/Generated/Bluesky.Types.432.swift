import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyDraftDefsDraftEmbedImageMember: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        @Named("localRef")
        public var localRef: Bluesky.AppBskyDraftDefsDraftEmbedLocalRef
        public var alt: String?

        public init(type: String, localRef: Bluesky.AppBskyDraftDefsDraftEmbedLocalRef, alt: String? = nil) {
            self.type = type
            self.localRef = localRef
            self.alt = alt
        }
    }
}
