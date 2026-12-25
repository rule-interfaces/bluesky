import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyGraphDefsListViewerState: Hashable, Sendable, JSON.Coded {
        public var muted: Bool?
        public var blocked: String?
        @Named("referenceListOptOut")
        public var referenceListOptOut: String?

        public init(muted: Bool? = nil, blocked: String? = nil, referenceListOptOut: String? = nil) {
            self.muted = muted
            self.blocked = blocked
            self.referenceListOptOut = referenceListOptOut
        }
    }
}
