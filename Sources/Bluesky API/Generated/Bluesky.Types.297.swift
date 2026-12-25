import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyUnspeccedDefsThreadItemPost: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var post: Bluesky.AppBskyFeedDefsPostView
        @Named("moreParents")
        public var moreParents: Bool
        @Named("moreReplies")
        public var moreReplies: Int64
        @Named("opThread")
        public var opThread: Bool
        @Named("hiddenByThreadgate")
        public var hiddenByThreadgate: Bool
        @Named("mutedByViewer")
        public var mutedByViewer: Bool
        @Named("opThreadPostIndex")
        public var opThreadPostIndex: Int64?
        @Named("opThreadPostCount")
        public var opThreadPostCount: Int64?

        public init(
            type: String,
            post: Bluesky.AppBskyFeedDefsPostView,
            moreParents: Bool,
            moreReplies: Int64,
            opThread: Bool,
            hiddenByThreadgate: Bool,
            mutedByViewer: Bool,
            opThreadPostIndex: Int64? = nil,
            opThreadPostCount: Int64? = nil
        ) {
            self.type = type
            self.post = post
            self.moreParents = moreParents
            self.moreReplies = moreReplies
            self.opThread = opThread
            self.hiddenByThreadgate = hiddenByThreadgate
            self.mutedByViewer = mutedByViewer
            self.opThreadPostIndex = opThreadPostIndex
            self.opThreadPostCount = opThreadPostCount
        }
    }
}
