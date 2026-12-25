import Coder_Macros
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

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyActorDefsNux: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var completed: Bool
        public var data: String?
        @Named("expiresAt")
        public var expiresAt: String?

        public init(id: String, completed: Bool, data: String? = nil, expiresAt: String? = nil) {
            self.id = id
            self.completed = completed
            self.data = data
            self.expiresAt = expiresAt
        }
    }
}
