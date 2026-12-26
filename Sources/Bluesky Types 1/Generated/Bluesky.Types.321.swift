public import Bluesky
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyDraftDefsDraftEmbedLocalRef: Hashable, Sendable, JSON.Coded {
        public var path: String

        public init(path: String) {
            self.path = path
        }
    }
}
