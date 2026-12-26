public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyActorDefsLiveEventPreferences: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyActorDefsLiveEventPreferences.TypeValue
        @Named("hiddenFeedIds")
        public var hiddenFeedIds: [String]?
        @Named("hideAllFeeds")
        public var hideAllFeeds: Bool?

        public init(hiddenFeedIds: [String]? = nil, hideAllFeeds: Bool? = nil) {
            self.hiddenFeedIds = hiddenFeedIds
            self.hideAllFeeds = hideAllFeeds
            self.type = .appBskyActorDefsLiveEventPreferences
        }

        private init(type: Bluesky.AppBskyActorDefsLiveEventPreferences.TypeValue, hiddenFeedIds: [String]?, hideAllFeeds: Bool?) {
            self.type = type
            self.hiddenFeedIds = hiddenFeedIds
            self.hideAllFeeds = hideAllFeeds
        }
    }
}

extension Bluesky.AppBskyActorDefsLiveEventPreferences.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyActorDefsLiveEventPreferences {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyActorDefsLiveEventPreferences = "app.bsky.actor.defs#liveEventPreferences"
    }
}
