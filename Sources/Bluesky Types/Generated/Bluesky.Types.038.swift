public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyUnspeccedGetAtmosphereExploreTabPublicationList: Hashable, Sendable, JSON.Coded {
        public var items: [Bluesky.AppBskyUnspeccedGetAtmosphereExploreTabPublicationItem]
        @Named("recIdStr")
        public var recIdStr: String?

        public init(items: [Bluesky.AppBskyUnspeccedGetAtmosphereExploreTabPublicationItem], recIdStr: String? = nil) {
            self.items = items
            self.recIdStr = recIdStr
        }
    }
}
