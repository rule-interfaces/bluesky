import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyGraphDefsRelationship: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var did: String
        public var following: String?
        @Named("followedBy")
        public var followedBy: String?
        public var blocking: String?
        @Named("blockedBy")
        public var blockedBy: String?
        @Named("blockingByList")
        public var blockingByList: String?
        @Named("blockedByList")
        public var blockedByList: String?

        public init(
            type: String,
            did: String,
            following: String? = nil,
            followedBy: String? = nil,
            blocking: String? = nil,
            blockedBy: String? = nil,
            blockingByList: String? = nil,
            blockedByList: String? = nil
        ) {
            self.type = type
            self.did = did
            self.following = following
            self.followedBy = followedBy
            self.blocking = blocking
            self.blockedBy = blockedBy
            self.blockingByList = blockingByList
            self.blockedByList = blockedByList
        }
    }
}
