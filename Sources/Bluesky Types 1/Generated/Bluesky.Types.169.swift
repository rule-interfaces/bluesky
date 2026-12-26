public import Bluesky
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyActorDefsBskyAppProgressGuide: Hashable, Sendable, JSON.Coded {
        public var guide: String

        public init(guide: String) {
            self.guide = guide
        }
    }
}
