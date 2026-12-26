public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyContactDefsMatchAndContactIndex: Hashable, Sendable, JSON.Coded {
        public var match: Bluesky.AppBskyActorDefsProfileView
        @Named("contactIndex")
        public var contactIndex: Int64

        public init(match: Bluesky.AppBskyActorDefsProfileView, contactIndex: Int64) {
            self.match = match
            self.contactIndex = contactIndex
        }
    }
}
