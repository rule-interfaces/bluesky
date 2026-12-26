public import Bluesky
public import Bluesky_API_Contracts_1
public import Bluesky_AT_Protocol
public import Bluesky_Types
public import Bluesky_Types_1
public import Coder
public import IETF_RFC_3986
public import IETF_RFC_5646
public import JSON

extension Bluesky.Path.App.Bsky {
    public struct Feed: Sendable {
        package let contract: BlueskyContracts.API
    }
}

extension Bluesky.Path.App.Bsky {
    public var feed: Bluesky.Path.App.Bsky.Feed { .init(contract: contract) }
}

extension Bluesky.Path.App.Bsky.Feed {
    public func describeFeedGenerator() async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Feed.Reply.DescribeFeedGenerator { try await self.contract.app.bsky.feed.describeFeedGenerator() }

    public func getActorFeeds(
        actor: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Feed.Reply.GetActorFeeds {
        try await self.contract.app.bsky.feed.getActorFeeds(BlueskyContracts1.App.Bsky.Feed.Request.GetActorFeedsQuery(actor: actor, limit: limit, cursor: cursor))
    }

    public func getActorLikes(
        actor: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Feed.Reply.GetActorLikes {
        try await self.contract.app.bsky.feed.getActorLikes(BlueskyContracts1.App.Bsky.Feed.Request.GetActorLikesQuery(actor: actor, limit: limit, cursor: cursor))
    }

    public func getAuthorFeed(
        actor: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>,
        limit: Int64? = nil,
        cursor: String? = nil,
        filter: String? = nil,
        includePins: Bool? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Feed.Reply.GetAuthorFeed {
        try await self.contract.app.bsky.feed.getAuthorFeed(
            BlueskyContracts1.App.Bsky.Feed.Request.GetAuthorFeedQuery(actor: actor, limit: limit, cursor: cursor, filter: filter, includePins: includePins)
        )
    }

    public func getFeed(feed: Coder::Coder.Text<Bluesky.ATProtocol.URI>, limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Feed.Reply.GetFeed {
        try await self.contract.app.bsky.feed.getFeed(BlueskyContracts1.App.Bsky.Feed.Request.GetFeedQuery(feed: feed, limit: limit, cursor: cursor))
    }

    public func getFeedGenerator(feed: Coder::Coder.Text<Bluesky.ATProtocol.URI>) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Feed.Reply.GetFeedGenerator {
        try await self.contract.app.bsky.feed.getFeedGenerator(BlueskyContracts1.App.Bsky.Feed.Request.GetFeedGeneratorQuery(feed: feed))
    }

    public func getFeedGenerators(feeds: [Coder::Coder.Text<Bluesky.ATProtocol.URI>]) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Feed.Reply.GetFeedGenerators {
        try await self.contract.app.bsky.feed.getFeedGenerators(BlueskyContracts1.App.Bsky.Feed.Request.GetFeedGeneratorsQuery(feeds: feeds))
    }

    public func getFeedSkeleton(
        feed: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Feed.Reply.GetFeedSkeleton {
        try await self.contract.app.bsky.feed.getFeedSkeleton(BlueskyContracts1.App.Bsky.Feed.Request.GetFeedSkeletonQuery(feed: feed, limit: limit, cursor: cursor))
    }

    public func getLikes(
        uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
        cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>? = nil,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Feed.Reply.GetLikes {
        try await self.contract.app.bsky.feed.getLikes(BlueskyContracts1.App.Bsky.Feed.Request.GetLikesQuery(uri: uri, cid: cid, limit: limit, cursor: cursor))
    }

    public func getListFeed(
        list: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
        limit: Int64? = nil,
        cursor: String? = nil,
        since: String? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Feed.Reply.GetListFeed {
        try await self.contract.app.bsky.feed.getListFeed(BlueskyContracts1.App.Bsky.Feed.Request.GetListFeedQuery(list: list, limit: limit, cursor: cursor, since: since))
    }

    public func getPostThread(
        uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
        depth: Int64? = nil,
        parentHeight: Int64? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Feed.Reply.GetPostThread {
        try await self.contract.app.bsky.feed.getPostThread(BlueskyContracts1.App.Bsky.Feed.Request.GetPostThreadQuery(uri: uri, depth: depth, parentHeight: parentHeight))
    }

    public func getPostVersions(uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Feed.Reply.GetPostVersions {
        try await self.contract.app.bsky.feed.getPostVersions(BlueskyContracts1.App.Bsky.Feed.Request.GetPostVersionsQuery(uri: uri))
    }

    public func getPosts(uris: [Coder::Coder.Text<Bluesky.ATProtocol.URI>]) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Feed.Reply.GetPosts {
        try await self.contract.app.bsky.feed.getPosts(BlueskyContracts1.App.Bsky.Feed.Request.GetPostsQuery(uris: uris))
    }

    public func getQuotes(
        uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
        cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>? = nil,
        limit: Int64? = nil,
        cursor: String? = nil,
        sort: String? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Feed.Reply.GetQuotes {
        try await self.contract.app.bsky.feed.getQuotes(BlueskyContracts1.App.Bsky.Feed.Request.GetQuotesQuery(uri: uri, cid: cid, limit: limit, cursor: cursor, sort: sort))
    }

    public func getRepostedBy(
        uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
        cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>? = nil,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Feed.Reply.GetRepostedBy {
        try await self.contract.app.bsky.feed.getRepostedBy(BlueskyContracts1.App.Bsky.Feed.Request.GetRepostedByQuery(uri: uri, cid: cid, limit: limit, cursor: cursor))
    }

    public func getSuggestedFeeds(limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Feed.Reply.GetSuggestedFeeds {
        try await self.contract.app.bsky.feed.getSuggestedFeeds(BlueskyContracts1.App.Bsky.Feed.Request.GetSuggestedFeedsQuery(limit: limit, cursor: cursor))
    }

    public func getTimeline(
        algorithm: String? = nil,
        limit: Int64? = nil,
        cursor: String? = nil,
        since: String? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Feed.Reply.GetTimeline {
        try await self.contract.app.bsky.feed.getTimeline(BlueskyContracts1.App.Bsky.Feed.Request.GetTimelineQuery(algorithm: algorithm, limit: limit, cursor: cursor, since: since))
    }

    public func searchPosts(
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
    ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Feed.Reply.SearchPosts {
        try await self.contract.app.bsky.feed.searchPosts(
            BlueskyContracts1.App.Bsky.Feed.Request.SearchPostsQuery(
                q: q,
                sort: sort,
                since: since,
                until: until,
                mentions: mentions,
                author: author,
                lang: lang,
                domain: domain,
                url: url,
                tag: tag,
                limit: limit,
                cursor: cursor
            )
        )
    }

    public func searchPostsV2(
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
    ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Feed.Reply.SearchPostsV2 {
        try await self.contract.app.bsky.feed.searchPostsV2(
            BlueskyContracts1.App.Bsky.Feed.Request.SearchPostsV2Query(
                cursor: cursor,
                limit: limit,
                query: query,
                sort: sort,
                authors: authors,
                mentions: mentions,
                domains: domains,
                urls: urls,
                embeddedAtUris: embeddedAtUris,
                hashtags: hashtags,
                topics: topics,
                excludeAuthors: excludeAuthors,
                excludeMentions: excludeMentions,
                excludeDomains: excludeDomains,
                excludeUrls: excludeUrls,
                excludeEmbeddedAtUris: excludeEmbeddedAtUris,
                excludeHashtags: excludeHashtags,
                since: since,
                until: until,
                allTime: allTime,
                languages: languages,
                excludeLanguages: excludeLanguages,
                hasMedia: hasMedia,
                hasVideo: hasVideo,
                replyParentUri: replyParentUri,
                threadRootUri: threadRootUri,
                excludeReplies: excludeReplies,
                repliesOnly: repliesOnly,
                following: following,
                queryLanguage: queryLanguage
            )
        )
    }

    public func searchTopics(q: String? = nil, limit: Int64? = nil) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Feed.Reply.SearchTopics {
        try await self.contract.app.bsky.feed.searchTopics(BlueskyContracts1.App.Bsky.Feed.Request.SearchTopicsQuery(q: q, limit: limit))
    }

    public func sendInteractions(interactions: [Bluesky.AppBskyFeedDefsInteraction], feed: Coder::Coder.Text<Bluesky.ATProtocol.URI>? = nil) async throws(Bluesky.Failure) -> JSON {
        try await self.contract.app.bsky.feed.sendInteractions(BlueskyContracts1.App.Bsky.Feed.Request.SendInteractions(interactions: interactions, feed: feed))
    }
}
