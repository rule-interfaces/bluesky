public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyDraftDefsDraftEmbedImageMember: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyDraftDefsDraftEmbedImageMember.TypeValue
        @Named("localRef")
        public var localRef: Bluesky.AppBskyDraftDefsDraftEmbedLocalRef
        public var alt: String?

        public init(localRef: Bluesky.AppBskyDraftDefsDraftEmbedLocalRef, alt: String? = nil) {
            self.localRef = localRef
            self.alt = alt
            self.type = .appBskyDraftDefsDraftEmbedImage
        }

        private init(type: Bluesky.AppBskyDraftDefsDraftEmbedImageMember.TypeValue, localRef: Bluesky.AppBskyDraftDefsDraftEmbedLocalRef, alt: String?) {
            self.type = type
            self.localRef = localRef
            self.alt = alt
        }
    }
}

extension Bluesky.AppBskyDraftDefsDraftEmbedImageMember.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyDraftDefsDraftEmbedImageMember {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyDraftDefsDraftEmbedImage = "app.bsky.draft.defs#draftEmbedImage"
    }
}
