public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyUnspeccedDefsThreadItemPost: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyUnspeccedDefsThreadItemPost.TypeValue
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
            post: Bluesky.AppBskyFeedDefsPostView,
            moreParents: Bool,
            moreReplies: Int64,
            opThread: Bool,
            hiddenByThreadgate: Bool,
            mutedByViewer: Bool,
            opThreadPostIndex: Int64? = nil,
            opThreadPostCount: Int64? = nil
        ) {
            self.post = post
            self.moreParents = moreParents
            self.moreReplies = moreReplies
            self.opThread = opThread
            self.hiddenByThreadgate = hiddenByThreadgate
            self.mutedByViewer = mutedByViewer
            self.opThreadPostIndex = opThreadPostIndex
            self.opThreadPostCount = opThreadPostCount
            self.type = .appBskyUnspeccedDefsThreadItemPost
        }

        private init(
            type: Bluesky.AppBskyUnspeccedDefsThreadItemPost.TypeValue,
            post: Bluesky.AppBskyFeedDefsPostView,
            moreParents: Bool,
            moreReplies: Int64,
            opThread: Bool,
            hiddenByThreadgate: Bool,
            mutedByViewer: Bool,
            opThreadPostIndex: Int64?,
            opThreadPostCount: Int64?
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

extension Bluesky.AppBskyUnspeccedDefsThreadItemPost.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyUnspeccedDefsThreadItemPost {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyUnspeccedDefsThreadItemPost = "app.bsky.unspecced.defs#threadItemPost"
    }
}
