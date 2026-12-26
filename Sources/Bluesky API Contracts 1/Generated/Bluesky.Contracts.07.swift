public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_Form
import Bluesky_AT_Protocol_JSON
public import Bluesky_Types
public import Bluesky_Types_1
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
import Form_IETF_RFC_5646
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
public import IETF_RFC_5646
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_5646
public import JSON_Macros
public import W3C_DID
import W3C_DID_Form
import W3C_DID_JSON

extension BlueskyContracts1.App.Bsky {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Feed: Feed.Interface, Sendable {
        public protocol Interface {
            func describeFeedGenerator() async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Feed.Reply.DescribeFeedGenerator
            func getActorFeeds(_ query: BlueskyContracts1.App.Bsky.Feed.Request.GetActorFeedsQuery) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Feed.Reply.GetActorFeeds
            func getActorLikes(_ query: BlueskyContracts1.App.Bsky.Feed.Request.GetActorLikesQuery) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Feed.Reply.GetActorLikes
            func getAuthorFeed(_ query: BlueskyContracts1.App.Bsky.Feed.Request.GetAuthorFeedQuery) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Feed.Reply.GetAuthorFeed
            func getFeed(_ query: BlueskyContracts1.App.Bsky.Feed.Request.GetFeedQuery) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Feed.Reply.GetFeed
            func getFeedGenerator(_ query: BlueskyContracts1.App.Bsky.Feed.Request.GetFeedGeneratorQuery) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Feed.Reply.GetFeedGenerator
            func getFeedGenerators(_ query: BlueskyContracts1.App.Bsky.Feed.Request.GetFeedGeneratorsQuery) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Feed.Reply.GetFeedGenerators
            func getFeedSkeleton(_ query: BlueskyContracts1.App.Bsky.Feed.Request.GetFeedSkeletonQuery) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Feed.Reply.GetFeedSkeleton
            func getLikes(_ query: BlueskyContracts1.App.Bsky.Feed.Request.GetLikesQuery) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Feed.Reply.GetLikes
            func getListFeed(_ query: BlueskyContracts1.App.Bsky.Feed.Request.GetListFeedQuery) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Feed.Reply.GetListFeed
            func getPostThread(_ query: BlueskyContracts1.App.Bsky.Feed.Request.GetPostThreadQuery) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Feed.Reply.GetPostThread
            func getPostVersions(_ query: BlueskyContracts1.App.Bsky.Feed.Request.GetPostVersionsQuery) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Feed.Reply.GetPostVersions
            func getPosts(_ query: BlueskyContracts1.App.Bsky.Feed.Request.GetPostsQuery) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Feed.Reply.GetPosts
            func getQuotes(_ query: BlueskyContracts1.App.Bsky.Feed.Request.GetQuotesQuery) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Feed.Reply.GetQuotes
            func getRepostedBy(_ query: BlueskyContracts1.App.Bsky.Feed.Request.GetRepostedByQuery) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Feed.Reply.GetRepostedBy
            func getSuggestedFeeds(_ query: BlueskyContracts1.App.Bsky.Feed.Request.GetSuggestedFeedsQuery) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Feed.Reply.GetSuggestedFeeds
            func getTimeline(_ query: BlueskyContracts1.App.Bsky.Feed.Request.GetTimelineQuery) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Feed.Reply.GetTimeline
            func searchPosts(_ query: BlueskyContracts1.App.Bsky.Feed.Request.SearchPostsQuery) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Feed.Reply.SearchPosts
            func searchPostsV2(_ query: BlueskyContracts1.App.Bsky.Feed.Request.SearchPostsV2Query) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Feed.Reply.SearchPostsV2
            func searchTopics(_ query: BlueskyContracts1.App.Bsky.Feed.Request.SearchTopicsQuery) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Feed.Reply.SearchTopics
            func sendInteractions(_ request: BlueskyContracts1.App.Bsky.Feed.Request.SendInteractions) async throws(Bluesky.Failure) -> JSON
        }
    }
}

extension BlueskyContracts1.App.Bsky.Feed: HTTP.Interface {}

extension BlueskyContracts1.App.Bsky.Feed.DescribeFeedGenerator: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.feed.describeFeedGenerator"
    }
}

extension BlueskyContracts1.App.Bsky.Feed.GetActorFeeds: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.feed.getActorFeeds"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Feed.Request.GetActorFeedsQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Feed.GetActorLikes: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.feed.getActorLikes"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Feed.Request.GetActorLikesQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Feed.GetAuthorFeed: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.feed.getAuthorFeed"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Feed.Request.GetAuthorFeedQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Feed.GetFeed: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.feed.getFeed"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Feed.Request.GetFeedQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Feed.GetFeedGenerator: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.feed.getFeedGenerator"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Feed.Request.GetFeedGeneratorQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Feed.GetFeedGenerators: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.feed.getFeedGenerators"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Feed.Request.GetFeedGeneratorsQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Feed.GetFeedSkeleton: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.feed.getFeedSkeleton"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Feed.Request.GetFeedSkeletonQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Feed.GetLikes: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.feed.getLikes"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Feed.Request.GetLikesQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Feed.GetListFeed: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.feed.getListFeed"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Feed.Request.GetListFeedQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Feed.GetPostThread: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.feed.getPostThread"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Feed.Request.GetPostThreadQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Feed.GetPostVersions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.feed.getPostVersions"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Feed.Request.GetPostVersionsQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Feed.GetPosts: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.feed.getPosts"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Feed.Request.GetPostsQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Feed.GetQuotes: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.feed.getQuotes"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Feed.Request.GetQuotesQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Feed.GetRepostedBy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.feed.getRepostedBy"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Feed.Request.GetRepostedByQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Feed.GetSuggestedFeeds: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.feed.getSuggestedFeeds"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Feed.Request.GetSuggestedFeedsQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Feed.GetTimeline: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.feed.getTimeline"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Feed.Request.GetTimelineQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Feed.SearchPosts: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.feed.searchPosts"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Feed.Request.SearchPostsQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Feed.SearchPostsV2: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.feed.searchPostsV2"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Feed.Request.SearchPostsV2Query.self)
    }
}

extension BlueskyContracts1.App.Bsky.Feed.SearchTopics: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.feed.searchTopics"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Feed.Request.SearchTopicsQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Feed.SendInteractions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/app.bsky.feed.sendInteractions"
        HTTP.Body.json(BlueskyContracts1.App.Bsky.Feed.Request.SendInteractions.self)
    }
}

extension BlueskyContracts1.App.Bsky.Feed {
    public enum Request {}
}

extension BlueskyContracts1.App.Bsky.Feed.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetActorFeedsQuery: Hashable, Sendable, Form.Coded {
        public var actor: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>
        public var limit: Int64?
        public var cursor: String?

        public init(actor: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>, limit: Int64? = nil, cursor: String? = nil) {
            self.actor = actor
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Feed.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetActorLikesQuery: Hashable, Sendable, Form.Coded {
        public var actor: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>
        public var limit: Int64?
        public var cursor: String?

        public init(actor: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>, limit: Int64? = nil, cursor: String? = nil) {
            self.actor = actor
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Feed.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAuthorFeedQuery: Hashable, Sendable, Form.Coded {
        public var actor: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>
        public var limit: Int64?
        public var cursor: String?
        public var filter: String?
        @Named("includePins")
        public var includePins: Bool?

        public init(actor: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>, limit: Int64? = nil, cursor: String? = nil, filter: String? = nil, includePins: Bool? = nil) {
            self.actor = actor
            self.limit = limit
            self.cursor = cursor
            self.filter = filter
            self.includePins = includePins
        }
    }
}

extension BlueskyContracts1.App.Bsky.Feed.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetFeedQuery: Hashable, Sendable, Form.Coded {
        public var feed: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        public var limit: Int64?
        public var cursor: String?

        public init(feed: Coder::Coder.Text<Bluesky.ATProtocol.URI>, limit: Int64? = nil, cursor: String? = nil) {
            self.feed = feed
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Feed.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetFeedGeneratorQuery: Hashable, Sendable, Form.Coded {
        public var feed: Coder::Coder.Text<Bluesky.ATProtocol.URI>

        public init(feed: Coder::Coder.Text<Bluesky.ATProtocol.URI>) {
            self.feed = feed
        }
    }
}

extension BlueskyContracts1.App.Bsky.Feed.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetFeedGeneratorsQuery: Hashable, Sendable, Form.Coded {
        public var feeds: [Coder::Coder.Text<Bluesky.ATProtocol.URI>]

        public init(feeds: [Coder::Coder.Text<Bluesky.ATProtocol.URI>]) {
            self.feeds = feeds
        }
    }
}

extension BlueskyContracts1.App.Bsky.Feed.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetFeedSkeletonQuery: Hashable, Sendable, Form.Coded {
        public var feed: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        public var limit: Int64?
        public var cursor: String?

        public init(feed: Coder::Coder.Text<Bluesky.ATProtocol.URI>, limit: Int64? = nil, cursor: String? = nil) {
            self.feed = feed
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Feed.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetLikesQuery: Hashable, Sendable, Form.Coded {
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        public var cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>?
        public var limit: Int64?
        public var cursor: String?

        public init(uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>, cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>? = nil, limit: Int64? = nil, cursor: String? = nil) {
            self.uri = uri
            self.cid = cid
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Feed.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetListFeedQuery: Hashable, Sendable, Form.Coded {
        public var list: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        public var limit: Int64?
        public var cursor: String?
        public var since: String?

        public init(list: Coder::Coder.Text<Bluesky.ATProtocol.URI>, limit: Int64? = nil, cursor: String? = nil, since: String? = nil) {
            self.list = list
            self.limit = limit
            self.cursor = cursor
            self.since = since
        }
    }
}

extension BlueskyContracts1.App.Bsky.Feed.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetPostThreadQuery: Hashable, Sendable, Form.Coded {
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        public var depth: Int64?
        @Named("parentHeight")
        public var parentHeight: Int64?

        public init(uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>, depth: Int64? = nil, parentHeight: Int64? = nil) {
            self.uri = uri
            self.depth = depth
            self.parentHeight = parentHeight
        }
    }
}

extension BlueskyContracts1.App.Bsky.Feed.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetPostVersionsQuery: Hashable, Sendable, Form.Coded {
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>

        public init(uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>) {
            self.uri = uri
        }
    }
}

extension BlueskyContracts1.App.Bsky.Feed.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetPostsQuery: Hashable, Sendable, Form.Coded {
        public var uris: [Coder::Coder.Text<Bluesky.ATProtocol.URI>]

        public init(uris: [Coder::Coder.Text<Bluesky.ATProtocol.URI>]) {
            self.uris = uris
        }
    }
}

extension BlueskyContracts1.App.Bsky.Feed.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuotesQuery: Hashable, Sendable, Form.Coded {
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        public var cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>?
        public var limit: Int64?
        public var cursor: String?
        public var sort: String?

        public init(uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>, cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>? = nil, limit: Int64? = nil, cursor: String? = nil, sort: String? = nil) {
            self.uri = uri
            self.cid = cid
            self.limit = limit
            self.cursor = cursor
            self.sort = sort
        }
    }
}

extension BlueskyContracts1.App.Bsky.Feed.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetRepostedByQuery: Hashable, Sendable, Form.Coded {
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        public var cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>?
        public var limit: Int64?
        public var cursor: String?

        public init(uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>, cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>? = nil, limit: Int64? = nil, cursor: String? = nil) {
            self.uri = uri
            self.cid = cid
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Feed.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetSuggestedFeedsQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var cursor: String?

        public init(limit: Int64? = nil, cursor: String? = nil) {
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Feed.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetTimelineQuery: Hashable, Sendable, Form.Coded {
        public var algorithm: String?
        public var limit: Int64?
        public var cursor: String?
        public var since: String?

        public init(algorithm: String? = nil, limit: Int64? = nil, cursor: String? = nil, since: String? = nil) {
            self.algorithm = algorithm
            self.limit = limit
            self.cursor = cursor
            self.since = since
        }
    }
}

extension BlueskyContracts1.App.Bsky.Feed.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SearchPostsQuery: Hashable, Sendable, Form.Coded {
        public var q: String
        public var sort: String?
        public var since: String?
        public var until: String?
        public var mentions: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>?
        public var author: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>?
        public var lang: Coder::Coder.Text<IETF.RFC.`5646`.Tag>?
        public var domain: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var tag: [String]?
        public var limit: Int64?
        public var cursor: String?

        public init(
            q: String,
            sort: String? = nil,
            since: String? = nil,
            until: String? = nil,
            mentions: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>? = nil,
            author: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>? = nil,
            lang: Coder::Coder.Text<IETF.RFC.`5646`.Tag>? = nil,
            domain: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            tag: [String]? = nil,
            limit: Int64? = nil,
            cursor: String? = nil
        ) {
            self.q = q
            self.sort = sort
            self.since = since
            self.until = until
            self.mentions = mentions
            self.author = author
            self.lang = lang
            self.domain = domain
            self.url = url
            self.tag = tag
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Feed.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SearchPostsV2Query: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var limit: Int64?
        public var query: String?
        public var sort: String?
        public var authors: [Coder::Coder.Text<Bluesky.ATProtocol.Identifier>]?
        public var mentions: [Coder::Coder.Text<Bluesky.ATProtocol.Identifier>]?
        public var domains: [String]?
        public var urls: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]?
        @Named("embeddedAtUris")
        public var embeddedAtUris: [Coder::Coder.Text<Bluesky.ATProtocol.URI>]?
        public var hashtags: [String]?
        public var topics: [String]?
        @Named("excludeAuthors")
        public var excludeAuthors: [Coder::Coder.Text<Bluesky.ATProtocol.Identifier>]?
        @Named("excludeMentions")
        public var excludeMentions: [Coder::Coder.Text<Bluesky.ATProtocol.Identifier>]?
        @Named("excludeDomains")
        public var excludeDomains: [String]?
        @Named("excludeUrls")
        public var excludeUrls: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]?
        @Named("excludeEmbeddedAtUris")
        public var excludeEmbeddedAtUris: [Coder::Coder.Text<Bluesky.ATProtocol.URI>]?
        @Named("excludeHashtags")
        public var excludeHashtags: [String]?
        public var since: String?
        public var until: String?
        @Named("allTime")
        public var allTime: Bool?
        public var languages: [Coder::Coder.Text<IETF.RFC.`5646`.Tag>]?
        @Named("excludeLanguages")
        public var excludeLanguages: [Coder::Coder.Text<IETF.RFC.`5646`.Tag>]?
        @Named("hasMedia")
        public var hasMedia: Bool?
        @Named("hasVideo")
        public var hasVideo: Bool?
        @Named("replyParentUri")
        public var replyParentUri: Coder::Coder.Text<Bluesky.ATProtocol.URI>?
        @Named("threadRootUri")
        public var threadRootUri: Coder::Coder.Text<Bluesky.ATProtocol.URI>?
        @Named("excludeReplies")
        public var excludeReplies: Bool?
        @Named("repliesOnly")
        public var repliesOnly: Bool?
        public var following: Bool?
        @Named("queryLanguage")
        public var queryLanguage: String?

        public init(
            cursor: String? = nil,
            limit: Int64? = nil,
            query: String? = nil,
            sort: String? = nil,
            authors: [Coder::Coder.Text<Bluesky.ATProtocol.Identifier>]? = nil,
            mentions: [Coder::Coder.Text<Bluesky.ATProtocol.Identifier>]? = nil,
            domains: [String]? = nil,
            urls: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]? = nil,
            embeddedAtUris: [Coder::Coder.Text<Bluesky.ATProtocol.URI>]? = nil,
            hashtags: [String]? = nil,
            topics: [String]? = nil,
            excludeAuthors: [Coder::Coder.Text<Bluesky.ATProtocol.Identifier>]? = nil,
            excludeMentions: [Coder::Coder.Text<Bluesky.ATProtocol.Identifier>]? = nil,
            excludeDomains: [String]? = nil,
            excludeUrls: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]? = nil,
            excludeEmbeddedAtUris: [Coder::Coder.Text<Bluesky.ATProtocol.URI>]? = nil,
            excludeHashtags: [String]? = nil,
            since: String? = nil,
            until: String? = nil,
            allTime: Bool? = nil,
            languages: [Coder::Coder.Text<IETF.RFC.`5646`.Tag>]? = nil,
            excludeLanguages: [Coder::Coder.Text<IETF.RFC.`5646`.Tag>]? = nil,
            hasMedia: Bool? = nil,
            hasVideo: Bool? = nil,
            replyParentUri: Coder::Coder.Text<Bluesky.ATProtocol.URI>? = nil,
            threadRootUri: Coder::Coder.Text<Bluesky.ATProtocol.URI>? = nil,
            excludeReplies: Bool? = nil,
            repliesOnly: Bool? = nil,
            following: Bool? = nil,
            queryLanguage: String? = nil
        ) {
            self.cursor = cursor
            self.limit = limit
            self.query = query
            self.sort = sort
            self.authors = authors
            self.mentions = mentions
            self.domains = domains
            self.urls = urls
            self.embeddedAtUris = embeddedAtUris
            self.hashtags = hashtags
            self.topics = topics
            self.excludeAuthors = excludeAuthors
            self.excludeMentions = excludeMentions
            self.excludeDomains = excludeDomains
            self.excludeUrls = excludeUrls
            self.excludeEmbeddedAtUris = excludeEmbeddedAtUris
            self.excludeHashtags = excludeHashtags
            self.since = since
            self.until = until
            self.allTime = allTime
            self.languages = languages
            self.excludeLanguages = excludeLanguages
            self.hasMedia = hasMedia
            self.hasVideo = hasVideo
            self.replyParentUri = replyParentUri
            self.threadRootUri = threadRootUri
            self.excludeReplies = excludeReplies
            self.repliesOnly = repliesOnly
            self.following = following
            self.queryLanguage = queryLanguage
        }
    }
}

extension BlueskyContracts1.App.Bsky.Feed.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SearchTopicsQuery: Hashable, Sendable, Form.Coded {
        public var q: String?
        public var limit: Int64?

        public init(q: String? = nil, limit: Int64? = nil) {
            self.q = q
            self.limit = limit
        }
    }
}

extension BlueskyContracts1.App.Bsky.Feed.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendInteractions: Hashable, Sendable, JSON.Coded {
        public var interactions: [Bluesky.AppBskyFeedDefsInteraction]
        public var feed: Coder::Coder.Text<Bluesky.ATProtocol.URI>?

        public init(interactions: [Bluesky.AppBskyFeedDefsInteraction], feed: Coder::Coder.Text<Bluesky.ATProtocol.URI>? = nil) {
            self.interactions = interactions
            self.feed = feed
        }
    }
}

extension BlueskyContracts1.App.Bsky.Feed {
    public enum Reply {}
}

extension BlueskyContracts1.App.Bsky.Feed.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeFeedGenerator: Hashable, Sendable, JSON.Coded {
        public var did: Coder::Coder.Text<W3C.DID>
        public var feeds: [Bluesky.AppBskyFeedDescribeFeedGeneratorFeed]
        public var links: Bluesky.AppBskyFeedDescribeFeedGeneratorLinks?

        public init(did: Coder::Coder.Text<W3C.DID>, feeds: [Bluesky.AppBskyFeedDescribeFeedGeneratorFeed], links: Bluesky.AppBskyFeedDescribeFeedGeneratorLinks? = nil) {
            self.did = did
            self.feeds = feeds
            self.links = links
        }
    }
}

extension BlueskyContracts1.App.Bsky.Feed.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetActorFeeds: Hashable, Sendable, JSON.Coded {
        public var feeds: [Bluesky.AppBskyFeedDefsGeneratorView]
        public var cursor: String?

        public init(feeds: [Bluesky.AppBskyFeedDefsGeneratorView], cursor: String? = nil) {
            self.feeds = feeds
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Feed.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetActorLikes: Hashable, Sendable, JSON.Coded {
        public var feed: [Bluesky.AppBskyFeedDefsFeedViewPost]
        public var cursor: String?

        public init(feed: [Bluesky.AppBskyFeedDefsFeedViewPost], cursor: String? = nil) {
            self.feed = feed
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Feed.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAuthorFeed: Hashable, Sendable, JSON.Coded {
        public var feed: [Bluesky.AppBskyFeedDefsFeedViewPost]
        public var cursor: String?

        public init(feed: [Bluesky.AppBskyFeedDefsFeedViewPost], cursor: String? = nil) {
            self.feed = feed
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Feed.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetFeed: Hashable, Sendable, JSON.Coded {
        public var feed: [Bluesky.AppBskyFeedDefsFeedViewPost]
        public var cursor: String?

        public init(feed: [Bluesky.AppBskyFeedDefsFeedViewPost], cursor: String? = nil) {
            self.feed = feed
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Feed.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetFeedGenerator: Hashable, Sendable, JSON.Coded {
        public var view: Bluesky.AppBskyFeedDefsGeneratorView
        @Named("isOnline")
        public var isOnline: Bool
        @Named("isValid")
        public var isValid: Bool

        public init(view: Bluesky.AppBskyFeedDefsGeneratorView, isOnline: Bool, isValid: Bool) {
            self.view = view
            self.isOnline = isOnline
            self.isValid = isValid
        }
    }
}

extension BlueskyContracts1.App.Bsky.Feed.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetFeedGenerators: Hashable, Sendable, JSON.Coded {
        public var feeds: [Bluesky.AppBskyFeedDefsGeneratorView]

        public init(feeds: [Bluesky.AppBskyFeedDefsGeneratorView]) {
            self.feeds = feeds
        }
    }
}

extension BlueskyContracts1.App.Bsky.Feed.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetFeedSkeleton: Hashable, Sendable, JSON.Coded {
        public var feed: [Bluesky.AppBskyFeedDefsSkeletonFeedPost]
        public var cursor: String?
        @Named("reqId")
        public var reqId: String?

        public init(feed: [Bluesky.AppBskyFeedDefsSkeletonFeedPost], cursor: String? = nil, reqId: String? = nil) {
            self.feed = feed
            self.cursor = cursor
            self.reqId = reqId
        }
    }
}

extension BlueskyContracts1.App.Bsky.Feed.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetLikes: Hashable, Sendable, JSON.Coded {
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        public var likes: [Bluesky.AppBskyFeedGetLikesLike]
        public var cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>?
        public var cursor: String?

        public init(uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>, likes: [Bluesky.AppBskyFeedGetLikesLike], cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>? = nil, cursor: String? = nil) {
            self.uri = uri
            self.likes = likes
            self.cid = cid
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Feed.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetListFeed: Hashable, Sendable, JSON.Coded {
        public var feed: [Bluesky.AppBskyFeedDefsFeedViewPost]
        public var cursor: String?
        @Named("startCursor")
        public var startCursor: String?

        public init(feed: [Bluesky.AppBskyFeedDefsFeedViewPost], cursor: String? = nil, startCursor: String? = nil) {
            self.feed = feed
            self.cursor = cursor
            self.startCursor = startCursor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Feed.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPostThread: Hashable, Sendable, JSON.Coded {
        public var thread: BlueskyContracts1.App.Bsky.Feed.Reply.GetPostThread.Thread
        public var threadgate: Bluesky.AppBskyFeedDefsThreadgateView?

        public init(thread: BlueskyContracts1.App.Bsky.Feed.Reply.GetPostThread.Thread, threadgate: Bluesky.AppBskyFeedDefsThreadgateView? = nil) {
            self.thread = thread
            self.threadgate = threadgate
        }
    }
}

extension BlueskyContracts1.App.Bsky.Feed.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPostVersions: Hashable, Sendable, JSON.Coded {
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        public var versions: [Bluesky.AppBskyFeedDefsPostView]

        public init(uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>, versions: [Bluesky.AppBskyFeedDefsPostView]) {
            self.uri = uri
            self.versions = versions
        }
    }
}

extension BlueskyContracts1.App.Bsky.Feed.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPosts: Hashable, Sendable, JSON.Coded {
        public var posts: [Bluesky.AppBskyFeedDefsPostView]

        public init(posts: [Bluesky.AppBskyFeedDefsPostView]) {
            self.posts = posts
        }
    }
}

extension BlueskyContracts1.App.Bsky.Feed.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuotes: Hashable, Sendable, JSON.Coded {
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        public var posts: [Bluesky.AppBskyFeedDefsPostView]
        public var cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>?
        public var cursor: String?

        public init(uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>, posts: [Bluesky.AppBskyFeedDefsPostView], cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>? = nil, cursor: String? = nil) {
            self.uri = uri
            self.posts = posts
            self.cid = cid
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Feed.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetRepostedBy: Hashable, Sendable, JSON.Coded {
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        @Named("repostedBy")
        public var repostedBy: [Bluesky.AppBskyActorDefsProfileView]
        public var cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>?
        public var cursor: String?

        public init(uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>, repostedBy: [Bluesky.AppBskyActorDefsProfileView], cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>? = nil, cursor: String? = nil) {
            self.uri = uri
            self.repostedBy = repostedBy
            self.cid = cid
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Feed.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSuggestedFeeds: Hashable, Sendable, JSON.Coded {
        public var feeds: [Bluesky.AppBskyFeedDefsGeneratorView]
        public var cursor: String?

        public init(feeds: [Bluesky.AppBskyFeedDefsGeneratorView], cursor: String? = nil) {
            self.feeds = feeds
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Feed.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTimeline: Hashable, Sendable, JSON.Coded {
        public var feed: [Bluesky.AppBskyFeedDefsFeedViewPost]
        public var cursor: String?
        @Named("startCursor")
        public var startCursor: String?

        public init(feed: [Bluesky.AppBskyFeedDefsFeedViewPost], cursor: String? = nil, startCursor: String? = nil) {
            self.feed = feed
            self.cursor = cursor
            self.startCursor = startCursor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Feed.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchPosts: Hashable, Sendable, JSON.Coded {
        public var posts: [Bluesky.AppBskyFeedDefsPostView]
        public var cursor: String?
        @Named("hitsTotal")
        public var hitsTotal: Int64?

        public init(posts: [Bluesky.AppBskyFeedDefsPostView], cursor: String? = nil, hitsTotal: Int64? = nil) {
            self.posts = posts
            self.cursor = cursor
            self.hitsTotal = hitsTotal
        }
    }
}

extension BlueskyContracts1.App.Bsky.Feed.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchPostsV2: Hashable, Sendable, JSON.Coded {
        public var posts: [Bluesky.AppBskyFeedDefsPostView]
        public var cursor: String?
        @Named("hitsTotal")
        public var hitsTotal: Int64?
        @Named("detectedQueryLanguages")
        public var detectedQueryLanguages: [BlueskyContracts1.App.Bsky.Feed.Reply.SearchPostsV2.DetectedQueryLanguages]?

        public init(
            posts: [Bluesky.AppBskyFeedDefsPostView],
            cursor: String? = nil,
            hitsTotal: Int64? = nil,
            detectedQueryLanguages: [BlueskyContracts1.App.Bsky.Feed.Reply.SearchPostsV2.DetectedQueryLanguages]? = nil
        ) {
            self.posts = posts
            self.cursor = cursor
            self.hitsTotal = hitsTotal
            self.detectedQueryLanguages = detectedQueryLanguages
        }
    }
}

extension BlueskyContracts1.App.Bsky.Feed.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchTopics: Hashable, Sendable, JSON.Coded {
        public var topics: [Bluesky.AppBskyFeedSearchTopicsTopicView]

        public init(topics: [Bluesky.AppBskyFeedSearchTopicsTopicView]) {
            self.topics = topics
        }
    }
}

extension BlueskyContracts1.App.Bsky.Feed.Reply.GetPostThread.Thread {
    public static var coder: Bluesky.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["$type"] == .string("app.bsky.feed.defs#blockedPost") && json["blocked"] == .bool(true) {
                    return .appBskyFeedDefsBlockedPost(try Bluesky.AppBskyFeedDefsBlockedPost.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.feed.defs#notFoundPost") && json["notFound"] == .bool(true) {
                    return .appBskyFeedDefsNotFoundPost(try Bluesky.AppBskyFeedDefsNotFoundPost.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.feed.defs#threadViewPost") {
                    return .appBskyFeedDefsThreadViewPost(try Bluesky.AppBskyFeedDefsThreadViewPost.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .appBskyFeedDefsThreadViewPost(let value): try Bluesky.AppBskyFeedDefsThreadViewPost.coder.json(value)
                case .appBskyFeedDefsNotFoundPost(let value): try Bluesky.AppBskyFeedDefsNotFoundPost.coder.json(value)
                case .appBskyFeedDefsBlockedPost(let value): try Bluesky.AppBskyFeedDefsBlockedPost.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension BlueskyContracts1.App.Bsky.Feed.Reply.GetPostThread {
    public enum Thread: Hashable, Sendable, JSON.Coded {
        indirect case appBskyFeedDefsThreadViewPost(Bluesky.AppBskyFeedDefsThreadViewPost)
        indirect case appBskyFeedDefsNotFoundPost(Bluesky.AppBskyFeedDefsNotFoundPost)
        indirect case appBskyFeedDefsBlockedPost(Bluesky.AppBskyFeedDefsBlockedPost)
        case other(JSON)
    }
}

extension BlueskyContracts1.App.Bsky.Feed.Reply.SearchPostsV2.DetectedQueryLanguages {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ja": .ja
            case "zh": .zh
            case "ko": .ko
            case "th": .th
            case "ar": .ar
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ja: "ja"
        case .zh: "zh"
        case .ko: "ko"
        case .th: "th"
        case .ar: "ar"
        case .other(let value): value
        }
    }
}

extension BlueskyContracts1.App.Bsky.Feed.Reply.SearchPostsV2 {
    public enum DetectedQueryLanguages: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ja
        case zh
        case ko
        case th
        case ar
        case other(String)
    }
}
