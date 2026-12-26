public import Bluesky
public import Bluesky_API_Contracts_1
public import Bluesky_AT_Protocol
public import Bluesky_Types
public import Bluesky_Types_1
public import Coder
public import IETF_RFC_3986
public import IETF_RFC_5646
public import W3C_DID

extension Bluesky.Path.App.Bsky {
    public struct Unspecced: Sendable {
        package let contract: BlueskyContracts.API
    }
}

extension Bluesky.Path.App.Bsky {
    public var unspecced: Bluesky.Path.App.Bsky.Unspecced { .init(contract: contract) }
}

extension Bluesky.Path.App.Bsky.Unspecced {
    public func getAgeAssuranceState() async throws(Bluesky.Failure) -> Bluesky.AppBskyUnspeccedDefsAgeAssuranceState { try await self.contract.app.bsky.unspecced.getAgeAssuranceState() }

    public func getAtmosphereActivityRecommendations(
        viewer: Coder::Coder.Text<W3C.DID>? = nil,
        limit: Int64? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetAtmosphereActivityRecommendations {
        try await self.contract.app.bsky.unspecced.getAtmosphereActivityRecommendations(
            BlueskyContracts1.App.Bsky.Unspecced.Request.GetAtmosphereActivityRecommendationsQuery(viewer: viewer, limit: limit)
        )
    }

    public func getAtmosphereApps(category: String? = nil) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetAtmosphereApps {
        try await self.contract.app.bsky.unspecced.getAtmosphereApps(BlueskyContracts1.App.Bsky.Unspecced.Request.GetAtmosphereAppsQuery(category: category))
    }

    public func getAtmosphereExploreArticleRecommendations(
        viewer: Coder::Coder.Text<W3C.DID>? = nil,
        limit: Int64? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetAtmosphereExploreArticleRecommendations {
        try await self.contract.app.bsky.unspecced.getAtmosphereExploreArticleRecommendations(
            BlueskyContracts1.App.Bsky.Unspecced.Request.GetAtmosphereExploreArticleRecommendationsQuery(viewer: viewer, limit: limit)
        )
    }

    public func getAtmosphereExploreGalleryRecommendations(
        viewer: Coder::Coder.Text<W3C.DID>? = nil,
        limit: Int64? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetAtmosphereExploreGalleryRecommendations {
        try await self.contract.app.bsky.unspecced.getAtmosphereExploreGalleryRecommendations(
            BlueskyContracts1.App.Bsky.Unspecced.Request.GetAtmosphereExploreGalleryRecommendationsQuery(viewer: viewer, limit: limit)
        )
    }

    public func getAtmosphereExplorePublicationRecommendations(
        viewer: Coder::Coder.Text<W3C.DID>? = nil,
        limit: Int64? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetAtmosphereExplorePublicationRecommendations {
        try await self.contract.app.bsky.unspecced.getAtmosphereExplorePublicationRecommendations(
            BlueskyContracts1.App.Bsky.Unspecced.Request.GetAtmosphereExplorePublicationRecommendationsQuery(viewer: viewer, limit: limit)
        )
    }

    public func getAtmosphereExploreTab(langs: [Coder::Coder.Text<IETF.RFC.`5646`.Tag>]? = nil) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetAtmosphereExploreTab {
        try await self.contract.app.bsky.unspecced.getAtmosphereExploreTab(BlueskyContracts1.App.Bsky.Unspecced.Request.GetAtmosphereExploreTabQuery(langs: langs))
    }

    public func getAtmosphereRecommendations(
        kind: String,
        limit: Int64? = nil,
        langs: [Coder::Coder.Text<IETF.RFC.`5646`.Tag>]? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetAtmosphereRecommendations {
        try await self.contract.app.bsky.unspecced.getAtmosphereRecommendations(BlueskyContracts1.App.Bsky.Unspecced.Request.GetAtmosphereRecommendationsQuery(kind: kind, limit: limit, langs: langs))
    }

    public func getAtmosphereRecommendedActivity(
        limit: Int64? = nil,
        langs: [Coder::Coder.Text<IETF.RFC.`5646`.Tag>]? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetAtmosphereRecommendedActivity {
        try await self.contract.app.bsky.unspecced.getAtmosphereRecommendedActivity(BlueskyContracts1.App.Bsky.Unspecced.Request.GetAtmosphereRecommendedActivityQuery(limit: limit, langs: langs))
    }

    public func getAtmosphereRecordView(
        uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
        cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetAtmosphereRecordView {
        try await self.contract.app.bsky.unspecced.getAtmosphereRecordView(BlueskyContracts1.App.Bsky.Unspecced.Request.GetAtmosphereRecordViewQuery(uri: uri, cid: cid))
    }

    public func getAtmosphereRecordViews(
        records: [Bluesky.AppBskyUnspeccedGetAtmosphereRecordViewsRecordRef]
    ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetAtmosphereRecordViews {
        try await self.contract.app.bsky.unspecced.getAtmosphereRecordViews(BlueskyContracts1.App.Bsky.Unspecced.Request.GetAtmosphereRecordViews(records: records))
    }

    public func getAtmosphereTimelineV2(cursor: String? = nil) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetAtmosphereTimelineV2 {
        try await self.contract.app.bsky.unspecced.getAtmosphereTimelineV2(BlueskyContracts1.App.Bsky.Unspecced.Request.GetAtmosphereTimelineV2Query(cursor: cursor))
    }

    public func getConfig() async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetConfig { try await self.contract.app.bsky.unspecced.getConfig() }

    public func getOnboardingSuggestedStarterPacks(limit: Int64? = nil) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetOnboardingSuggestedStarterPacks {
        try await self.contract.app.bsky.unspecced.getOnboardingSuggestedStarterPacks(BlueskyContracts1.App.Bsky.Unspecced.Request.GetOnboardingSuggestedStarterPacksQuery(limit: limit))
    }

    public func getOnboardingSuggestedStarterPacksSkeleton(
        viewer: Coder::Coder.Text<W3C.DID>? = nil,
        limit: Int64? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetOnboardingSuggestedStarterPacksSkeleton {
        try await self.contract.app.bsky.unspecced.getOnboardingSuggestedStarterPacksSkeleton(
            BlueskyContracts1.App.Bsky.Unspecced.Request.GetOnboardingSuggestedStarterPacksSkeletonQuery(viewer: viewer, limit: limit)
        )
    }

    public func getOnboardingSuggestedUsersSkeleton(
        viewer: Coder::Coder.Text<W3C.DID>? = nil,
        category: String? = nil,
        limit: Int64? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetOnboardingSuggestedUsersSkeleton {
        try await self.contract.app.bsky.unspecced.getOnboardingSuggestedUsersSkeleton(
            BlueskyContracts1.App.Bsky.Unspecced.Request.GetOnboardingSuggestedUsersSkeletonQuery(viewer: viewer, category: category, limit: limit)
        )
    }

    public func getPopularFeedGenerators(
        limit: Int64? = nil,
        cursor: String? = nil,
        query: String? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetPopularFeedGenerators {
        try await self.contract.app.bsky.unspecced.getPopularFeedGenerators(BlueskyContracts1.App.Bsky.Unspecced.Request.GetPopularFeedGeneratorsQuery(limit: limit, cursor: cursor, query: query))
    }

    public func getPostThreadOtherV2(anchor: Coder::Coder.Text<Bluesky.ATProtocol.URI>) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetPostThreadOtherV2 {
        try await self.contract.app.bsky.unspecced.getPostThreadOtherV2(BlueskyContracts1.App.Bsky.Unspecced.Request.GetPostThreadOtherV2Query(anchor: anchor))
    }

    public func getPostThreadV2(
        anchor: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
        above: Bool? = nil,
        below: Int64? = nil,
        branchingFactor: Int64? = nil,
        sort: String? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetPostThreadV2 {
        try await self.contract.app.bsky.unspecced.getPostThreadV2(
            BlueskyContracts1.App.Bsky.Unspecced.Request.GetPostThreadV2Query(anchor: anchor, above: above, below: below, branchingFactor: branchingFactor, sort: sort)
        )
    }

    public func getSuggestedFeeds(limit: Int64? = nil) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetSuggestedFeeds {
        try await self.contract.app.bsky.unspecced.getSuggestedFeeds(BlueskyContracts1.App.Bsky.Unspecced.Request.GetSuggestedFeedsQuery(limit: limit))
    }

    public func getSuggestedFeedsSkeleton(
        viewer: Coder::Coder.Text<W3C.DID>? = nil,
        limit: Int64? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetSuggestedFeedsSkeleton {
        try await self.contract.app.bsky.unspecced.getSuggestedFeedsSkeleton(BlueskyContracts1.App.Bsky.Unspecced.Request.GetSuggestedFeedsSkeletonQuery(viewer: viewer, limit: limit))
    }

    public func getSuggestedOnboardingUsers(category: String? = nil, limit: Int64? = nil) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetSuggestedOnboardingUsers {
        try await self.contract.app.bsky.unspecced.getSuggestedOnboardingUsers(BlueskyContracts1.App.Bsky.Unspecced.Request.GetSuggestedOnboardingUsersQuery(category: category, limit: limit))
    }

    public func getSuggestedStarterPacks(limit: Int64? = nil) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetSuggestedStarterPacks {
        try await self.contract.app.bsky.unspecced.getSuggestedStarterPacks(BlueskyContracts1.App.Bsky.Unspecced.Request.GetSuggestedStarterPacksQuery(limit: limit))
    }

    public func getSuggestedStarterPacksSkeleton(
        viewer: Coder::Coder.Text<W3C.DID>? = nil,
        limit: Int64? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetSuggestedStarterPacksSkeleton {
        try await self.contract.app.bsky.unspecced.getSuggestedStarterPacksSkeleton(BlueskyContracts1.App.Bsky.Unspecced.Request.GetSuggestedStarterPacksSkeletonQuery(viewer: viewer, limit: limit))
    }

    public func getSuggestedUsers(category: String? = nil, limit: Int64? = nil) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetSuggestedUsers {
        try await self.contract.app.bsky.unspecced.getSuggestedUsers(BlueskyContracts1.App.Bsky.Unspecced.Request.GetSuggestedUsersQuery(category: category, limit: limit))
    }

    public func getSuggestedUsersForDiscover(limit: Int64? = nil) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetSuggestedUsersForDiscover {
        try await self.contract.app.bsky.unspecced.getSuggestedUsersForDiscover(BlueskyContracts1.App.Bsky.Unspecced.Request.GetSuggestedUsersForDiscoverQuery(limit: limit))
    }

    public func getSuggestedUsersForDiscoverSkeleton(
        viewer: Coder::Coder.Text<W3C.DID>? = nil,
        limit: Int64? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetSuggestedUsersForDiscoverSkeleton {
        try await self.contract.app.bsky.unspecced.getSuggestedUsersForDiscoverSkeleton(
            BlueskyContracts1.App.Bsky.Unspecced.Request.GetSuggestedUsersForDiscoverSkeletonQuery(viewer: viewer, limit: limit)
        )
    }

    public func getSuggestedUsersForExplore(category: String? = nil, limit: Int64? = nil) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetSuggestedUsersForExplore {
        try await self.contract.app.bsky.unspecced.getSuggestedUsersForExplore(BlueskyContracts1.App.Bsky.Unspecced.Request.GetSuggestedUsersForExploreQuery(category: category, limit: limit))
    }

    public func getSuggestedUsersForExploreSkeleton(
        viewer: Coder::Coder.Text<W3C.DID>? = nil,
        category: String? = nil,
        limit: Int64? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetSuggestedUsersForExploreSkeleton {
        try await self.contract.app.bsky.unspecced.getSuggestedUsersForExploreSkeleton(
            BlueskyContracts1.App.Bsky.Unspecced.Request.GetSuggestedUsersForExploreSkeletonQuery(viewer: viewer, category: category, limit: limit)
        )
    }

    public func getSuggestedUsersForSeeMore(category: String? = nil, limit: Int64? = nil) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetSuggestedUsersForSeeMore {
        try await self.contract.app.bsky.unspecced.getSuggestedUsersForSeeMore(BlueskyContracts1.App.Bsky.Unspecced.Request.GetSuggestedUsersForSeeMoreQuery(category: category, limit: limit))
    }

    public func getSuggestedUsersForSeeMoreSkeleton(
        viewer: Coder::Coder.Text<W3C.DID>? = nil,
        category: String? = nil,
        limit: Int64? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetSuggestedUsersForSeeMoreSkeleton {
        try await self.contract.app.bsky.unspecced.getSuggestedUsersForSeeMoreSkeleton(
            BlueskyContracts1.App.Bsky.Unspecced.Request.GetSuggestedUsersForSeeMoreSkeletonQuery(viewer: viewer, category: category, limit: limit)
        )
    }

    public func getSuggestedUsersSkeleton(
        viewer: Coder::Coder.Text<W3C.DID>? = nil,
        category: String? = nil,
        limit: Int64? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetSuggestedUsersSkeleton {
        try await self.contract.app.bsky.unspecced.getSuggestedUsersSkeleton(
            BlueskyContracts1.App.Bsky.Unspecced.Request.GetSuggestedUsersSkeletonQuery(viewer: viewer, category: category, limit: limit)
        )
    }

    public func getSuggestionsSkeleton(
        viewer: Coder::Coder.Text<W3C.DID>? = nil,
        limit: Int64? = nil,
        cursor: String? = nil,
        relativeToDid: Coder::Coder.Text<W3C.DID>? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetSuggestionsSkeleton {
        try await self.contract.app.bsky.unspecced.getSuggestionsSkeleton(
            BlueskyContracts1.App.Bsky.Unspecced.Request.GetSuggestionsSkeletonQuery(viewer: viewer, limit: limit, cursor: cursor, relativeToDid: relativeToDid)
        )
    }

    public func getTaggedSuggestions() async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetTaggedSuggestions {
        try await self.contract.app.bsky.unspecced.getTaggedSuggestions()
    }

    public func getTrendingTopics(viewer: Coder::Coder.Text<W3C.DID>? = nil, limit: Int64? = nil) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetTrendingTopics {
        try await self.contract.app.bsky.unspecced.getTrendingTopics(BlueskyContracts1.App.Bsky.Unspecced.Request.GetTrendingTopicsQuery(viewer: viewer, limit: limit))
    }

    public func getTrends(limit: Int64? = nil) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetTrends {
        try await self.contract.app.bsky.unspecced.getTrends(BlueskyContracts1.App.Bsky.Unspecced.Request.GetTrendsQuery(limit: limit))
    }

    public func getTrendsSkeleton(viewer: Coder::Coder.Text<W3C.DID>? = nil, limit: Int64? = nil) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetTrendsSkeleton {
        try await self.contract.app.bsky.unspecced.getTrendsSkeleton(BlueskyContracts1.App.Bsky.Unspecced.Request.GetTrendsSkeletonQuery(viewer: viewer, limit: limit))
    }

    public func initAgeAssurance(email: String, language: String, countryCode: String) async throws(Bluesky.Failure) -> Bluesky.AppBskyUnspeccedDefsAgeAssuranceState {
        try await self.contract.app.bsky.unspecced.initAgeAssurance(BlueskyContracts1.App.Bsky.Unspecced.Request.InitAgeAssurance(email: email, language: language, countryCode: countryCode))
    }

    public func searchActorsSkeleton(
        q: String,
        viewer: Coder::Coder.Text<W3C.DID>? = nil,
        typeahead: Bool? = nil,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.SearchActorsSkeleton {
        try await self.contract.app.bsky.unspecced.searchActorsSkeleton(
            BlueskyContracts1.App.Bsky.Unspecced.Request.SearchActorsSkeletonQuery(q: q, viewer: viewer, typeahead: typeahead, limit: limit, cursor: cursor)
        )
    }

    public func searchPostsSkeleton(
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
        viewer: Coder::Coder.Text<W3C.DID>? = nil,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.SearchPostsSkeleton {
        try await self.contract.app.bsky.unspecced.searchPostsSkeleton(
            BlueskyContracts1.App.Bsky.Unspecced.Request.SearchPostsSkeletonQuery(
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
                viewer: viewer,
                limit: limit,
                cursor: cursor
            )
        )
    }

    public func searchStarterPacksSkeleton(
        q: String,
        viewer: Coder::Coder.Text<W3C.DID>? = nil,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.SearchStarterPacksSkeleton {
        try await self.contract.app.bsky.unspecced.searchStarterPacksSkeleton(
            BlueskyContracts1.App.Bsky.Unspecced.Request.SearchStarterPacksSkeletonQuery(q: q, viewer: viewer, limit: limit, cursor: cursor)
        )
    }
}
