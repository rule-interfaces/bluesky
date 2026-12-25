import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Bluesky.API.App.Bsky {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Unspecced: Unspecced.Interface, Sendable {
        public protocol Interface {
            func getAgeAssuranceState() async throws(Bluesky.Failure) -> Bluesky.AppBskyUnspeccedDefsAgeAssuranceState
            func getAtmosphereActivityRecommendations(
                _ query: Bluesky.API.App.Bsky.Unspecced.Request.GetAtmosphereActivityRecommendationsQuery
            ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetAtmosphereActivityRecommendations
            func getAtmosphereApps(_ query: Bluesky.API.App.Bsky.Unspecced.Request.GetAtmosphereAppsQuery) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetAtmosphereApps
            func getAtmosphereExploreArticleRecommendations(
                _ query: Bluesky.API.App.Bsky.Unspecced.Request.GetAtmosphereExploreArticleRecommendationsQuery
            ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetAtmosphereExploreArticleRecommendations
            func getAtmosphereExploreGalleryRecommendations(
                _ query: Bluesky.API.App.Bsky.Unspecced.Request.GetAtmosphereExploreGalleryRecommendationsQuery
            ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetAtmosphereExploreGalleryRecommendations
            func getAtmosphereExplorePublicationRecommendations(
                _ query: Bluesky.API.App.Bsky.Unspecced.Request.GetAtmosphereExplorePublicationRecommendationsQuery
            ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetAtmosphereExplorePublicationRecommendations
            func getAtmosphereExploreTab(
                _ query: Bluesky.API.App.Bsky.Unspecced.Request.GetAtmosphereExploreTabQuery
            ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetAtmosphereExploreTab
            func getAtmosphereRecommendations(
                _ query: Bluesky.API.App.Bsky.Unspecced.Request.GetAtmosphereRecommendationsQuery
            ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetAtmosphereRecommendations
            func getAtmosphereRecommendedActivity(
                _ query: Bluesky.API.App.Bsky.Unspecced.Request.GetAtmosphereRecommendedActivityQuery
            ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetAtmosphereRecommendedActivity
            func getAtmosphereRecordView(
                _ query: Bluesky.API.App.Bsky.Unspecced.Request.GetAtmosphereRecordViewQuery
            ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetAtmosphereRecordView
            func getAtmosphereRecordViews(
                _ request: Bluesky.API.App.Bsky.Unspecced.Request.GetAtmosphereRecordViews
            ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetAtmosphereRecordViews
            func getAtmosphereTimelineV2(
                _ query: Bluesky.API.App.Bsky.Unspecced.Request.GetAtmosphereTimelineV2Query
            ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetAtmosphereTimelineV2
            func getConfig() async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetConfig
            func getOnboardingSuggestedStarterPacks(
                _ query: Bluesky.API.App.Bsky.Unspecced.Request.GetOnboardingSuggestedStarterPacksQuery
            ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetOnboardingSuggestedStarterPacks
            func getOnboardingSuggestedStarterPacksSkeleton(
                _ query: Bluesky.API.App.Bsky.Unspecced.Request.GetOnboardingSuggestedStarterPacksSkeletonQuery
            ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetOnboardingSuggestedStarterPacksSkeleton
            func getOnboardingSuggestedUsersSkeleton(
                _ query: Bluesky.API.App.Bsky.Unspecced.Request.GetOnboardingSuggestedUsersSkeletonQuery
            ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetOnboardingSuggestedUsersSkeleton
            func getPopularFeedGenerators(
                _ query: Bluesky.API.App.Bsky.Unspecced.Request.GetPopularFeedGeneratorsQuery
            ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetPopularFeedGenerators
            func getPostThreadOtherV2(
                _ query: Bluesky.API.App.Bsky.Unspecced.Request.GetPostThreadOtherV2Query
            ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetPostThreadOtherV2
            func getPostThreadV2(_ query: Bluesky.API.App.Bsky.Unspecced.Request.GetPostThreadV2Query) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetPostThreadV2
            func getSuggestedFeeds(_ query: Bluesky.API.App.Bsky.Unspecced.Request.GetSuggestedFeedsQuery) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetSuggestedFeeds
            func getSuggestedFeedsSkeleton(
                _ query: Bluesky.API.App.Bsky.Unspecced.Request.GetSuggestedFeedsSkeletonQuery
            ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetSuggestedFeedsSkeleton
            func getSuggestedOnboardingUsers(
                _ query: Bluesky.API.App.Bsky.Unspecced.Request.GetSuggestedOnboardingUsersQuery
            ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetSuggestedOnboardingUsers
            func getSuggestedStarterPacks(
                _ query: Bluesky.API.App.Bsky.Unspecced.Request.GetSuggestedStarterPacksQuery
            ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetSuggestedStarterPacks
            func getSuggestedStarterPacksSkeleton(
                _ query: Bluesky.API.App.Bsky.Unspecced.Request.GetSuggestedStarterPacksSkeletonQuery
            ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetSuggestedStarterPacksSkeleton
            func getSuggestedUsers(_ query: Bluesky.API.App.Bsky.Unspecced.Request.GetSuggestedUsersQuery) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetSuggestedUsers
            func getSuggestedUsersForDiscover(
                _ query: Bluesky.API.App.Bsky.Unspecced.Request.GetSuggestedUsersForDiscoverQuery
            ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetSuggestedUsersForDiscover
            func getSuggestedUsersForDiscoverSkeleton(
                _ query: Bluesky.API.App.Bsky.Unspecced.Request.GetSuggestedUsersForDiscoverSkeletonQuery
            ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetSuggestedUsersForDiscoverSkeleton
            func getSuggestedUsersForExplore(
                _ query: Bluesky.API.App.Bsky.Unspecced.Request.GetSuggestedUsersForExploreQuery
            ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetSuggestedUsersForExplore
            func getSuggestedUsersForExploreSkeleton(
                _ query: Bluesky.API.App.Bsky.Unspecced.Request.GetSuggestedUsersForExploreSkeletonQuery
            ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetSuggestedUsersForExploreSkeleton
            func getSuggestedUsersForSeeMore(
                _ query: Bluesky.API.App.Bsky.Unspecced.Request.GetSuggestedUsersForSeeMoreQuery
            ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetSuggestedUsersForSeeMore
            func getSuggestedUsersForSeeMoreSkeleton(
                _ query: Bluesky.API.App.Bsky.Unspecced.Request.GetSuggestedUsersForSeeMoreSkeletonQuery
            ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetSuggestedUsersForSeeMoreSkeleton
            func getSuggestedUsersSkeleton(
                _ query: Bluesky.API.App.Bsky.Unspecced.Request.GetSuggestedUsersSkeletonQuery
            ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetSuggestedUsersSkeleton
            func getSuggestionsSkeleton(
                _ query: Bluesky.API.App.Bsky.Unspecced.Request.GetSuggestionsSkeletonQuery
            ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetSuggestionsSkeleton
            func getTaggedSuggestions() async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetTaggedSuggestions
            func getTrendingTopics(_ query: Bluesky.API.App.Bsky.Unspecced.Request.GetTrendingTopicsQuery) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetTrendingTopics
            func getTrends(_ query: Bluesky.API.App.Bsky.Unspecced.Request.GetTrendsQuery) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetTrends
            func getTrendsSkeleton(_ query: Bluesky.API.App.Bsky.Unspecced.Request.GetTrendsSkeletonQuery) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetTrendsSkeleton
            func initAgeAssurance(_ request: Bluesky.API.App.Bsky.Unspecced.Request.InitAgeAssurance) async throws(Bluesky.Failure) -> Bluesky.AppBskyUnspeccedDefsAgeAssuranceState
            func searchActorsSkeleton(
                _ query: Bluesky.API.App.Bsky.Unspecced.Request.SearchActorsSkeletonQuery
            ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.SearchActorsSkeleton
            func searchPostsSkeleton(_ query: Bluesky.API.App.Bsky.Unspecced.Request.SearchPostsSkeletonQuery) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.SearchPostsSkeleton
            func searchStarterPacksSkeleton(
                _ query: Bluesky.API.App.Bsky.Unspecced.Request.SearchStarterPacksSkeletonQuery
            ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.SearchStarterPacksSkeleton
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced: HTTP.Interface {}

extension Bluesky.API.App.Bsky.Unspecced.GetAgeAssuranceState: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getAgeAssuranceState"
    }
}

extension Bluesky.API.App.Bsky.Unspecced.GetAtmosphereActivityRecommendations: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getAtmosphereActivityRecommendations"
        HTTP.Query.form(Bluesky.API.App.Bsky.Unspecced.Request.GetAtmosphereActivityRecommendationsQuery.self)
    }
}

extension Bluesky.API.App.Bsky.Unspecced.GetAtmosphereApps: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getAtmosphereApps"
        HTTP.Query.form(Bluesky.API.App.Bsky.Unspecced.Request.GetAtmosphereAppsQuery.self)
    }
}

extension Bluesky.API.App.Bsky.Unspecced.GetAtmosphereExploreArticleRecommendations: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getAtmosphereExploreArticleRecommendations"
        HTTP.Query.form(Bluesky.API.App.Bsky.Unspecced.Request.GetAtmosphereExploreArticleRecommendationsQuery.self)
    }
}

extension Bluesky.API.App.Bsky.Unspecced.GetAtmosphereExploreGalleryRecommendations: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getAtmosphereExploreGalleryRecommendations"
        HTTP.Query.form(Bluesky.API.App.Bsky.Unspecced.Request.GetAtmosphereExploreGalleryRecommendationsQuery.self)
    }
}

extension Bluesky.API.App.Bsky.Unspecced.GetAtmosphereExplorePublicationRecommendations: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getAtmosphereExplorePublicationRecommendations"
        HTTP.Query.form(Bluesky.API.App.Bsky.Unspecced.Request.GetAtmosphereExplorePublicationRecommendationsQuery.self)
    }
}

extension Bluesky.API.App.Bsky.Unspecced.GetAtmosphereExploreTab: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getAtmosphereExploreTab"
        HTTP.Query.form(Bluesky.API.App.Bsky.Unspecced.Request.GetAtmosphereExploreTabQuery.self)
    }
}

extension Bluesky.API.App.Bsky.Unspecced.GetAtmosphereRecommendations: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getAtmosphereRecommendations"
        HTTP.Query.form(Bluesky.API.App.Bsky.Unspecced.Request.GetAtmosphereRecommendationsQuery.self)
    }
}

extension Bluesky.API.App.Bsky.Unspecced.GetAtmosphereRecommendedActivity: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getAtmosphereRecommendedActivity"
        HTTP.Query.form(Bluesky.API.App.Bsky.Unspecced.Request.GetAtmosphereRecommendedActivityQuery.self)
    }
}

extension Bluesky.API.App.Bsky.Unspecced.GetAtmosphereRecordView: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getAtmosphereRecordView"
        HTTP.Query.form(Bluesky.API.App.Bsky.Unspecced.Request.GetAtmosphereRecordViewQuery.self)
    }
}

extension Bluesky.API.App.Bsky.Unspecced.GetAtmosphereRecordViews: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/app.bsky.unspecced.getAtmosphereRecordViews"
        HTTP.Body.json(Bluesky.API.App.Bsky.Unspecced.Request.GetAtmosphereRecordViews.self)
    }
}

extension Bluesky.API.App.Bsky.Unspecced.GetAtmosphereTimelineV2: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getAtmosphereTimelineV2"
        HTTP.Query.form(Bluesky.API.App.Bsky.Unspecced.Request.GetAtmosphereTimelineV2Query.self)
    }
}

extension Bluesky.API.App.Bsky.Unspecced.GetConfig: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getConfig"
    }
}

extension Bluesky.API.App.Bsky.Unspecced.GetOnboardingSuggestedStarterPacks: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getOnboardingSuggestedStarterPacks"
        HTTP.Query.form(Bluesky.API.App.Bsky.Unspecced.Request.GetOnboardingSuggestedStarterPacksQuery.self)
    }
}

extension Bluesky.API.App.Bsky.Unspecced.GetOnboardingSuggestedStarterPacksSkeleton: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getOnboardingSuggestedStarterPacksSkeleton"
        HTTP.Query.form(Bluesky.API.App.Bsky.Unspecced.Request.GetOnboardingSuggestedStarterPacksSkeletonQuery.self)
    }
}

extension Bluesky.API.App.Bsky.Unspecced.GetOnboardingSuggestedUsersSkeleton: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getOnboardingSuggestedUsersSkeleton"
        HTTP.Query.form(Bluesky.API.App.Bsky.Unspecced.Request.GetOnboardingSuggestedUsersSkeletonQuery.self)
    }
}

extension Bluesky.API.App.Bsky.Unspecced.GetPopularFeedGenerators: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getPopularFeedGenerators"
        HTTP.Query.form(Bluesky.API.App.Bsky.Unspecced.Request.GetPopularFeedGeneratorsQuery.self)
    }
}

extension Bluesky.API.App.Bsky.Unspecced.GetPostThreadOtherV2: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getPostThreadOtherV2"
        HTTP.Query.form(Bluesky.API.App.Bsky.Unspecced.Request.GetPostThreadOtherV2Query.self)
    }
}

extension Bluesky.API.App.Bsky.Unspecced.GetPostThreadV2: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getPostThreadV2"
        HTTP.Query.form(Bluesky.API.App.Bsky.Unspecced.Request.GetPostThreadV2Query.self)
    }
}

extension Bluesky.API.App.Bsky.Unspecced.GetSuggestedFeeds: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getSuggestedFeeds"
        HTTP.Query.form(Bluesky.API.App.Bsky.Unspecced.Request.GetSuggestedFeedsQuery.self)
    }
}

extension Bluesky.API.App.Bsky.Unspecced.GetSuggestedFeedsSkeleton: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getSuggestedFeedsSkeleton"
        HTTP.Query.form(Bluesky.API.App.Bsky.Unspecced.Request.GetSuggestedFeedsSkeletonQuery.self)
    }
}

extension Bluesky.API.App.Bsky.Unspecced.GetSuggestedOnboardingUsers: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getSuggestedOnboardingUsers"
        HTTP.Query.form(Bluesky.API.App.Bsky.Unspecced.Request.GetSuggestedOnboardingUsersQuery.self)
    }
}

extension Bluesky.API.App.Bsky.Unspecced.GetSuggestedStarterPacks: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getSuggestedStarterPacks"
        HTTP.Query.form(Bluesky.API.App.Bsky.Unspecced.Request.GetSuggestedStarterPacksQuery.self)
    }
}

extension Bluesky.API.App.Bsky.Unspecced.GetSuggestedStarterPacksSkeleton: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getSuggestedStarterPacksSkeleton"
        HTTP.Query.form(Bluesky.API.App.Bsky.Unspecced.Request.GetSuggestedStarterPacksSkeletonQuery.self)
    }
}

extension Bluesky.API.App.Bsky.Unspecced.GetSuggestedUsers: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getSuggestedUsers"
        HTTP.Query.form(Bluesky.API.App.Bsky.Unspecced.Request.GetSuggestedUsersQuery.self)
    }
}

extension Bluesky.API.App.Bsky.Unspecced.GetSuggestedUsersForDiscover: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getSuggestedUsersForDiscover"
        HTTP.Query.form(Bluesky.API.App.Bsky.Unspecced.Request.GetSuggestedUsersForDiscoverQuery.self)
    }
}

extension Bluesky.API.App.Bsky.Unspecced.GetSuggestedUsersForDiscoverSkeleton: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getSuggestedUsersForDiscoverSkeleton"
        HTTP.Query.form(Bluesky.API.App.Bsky.Unspecced.Request.GetSuggestedUsersForDiscoverSkeletonQuery.self)
    }
}

extension Bluesky.API.App.Bsky.Unspecced.GetSuggestedUsersForExplore: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getSuggestedUsersForExplore"
        HTTP.Query.form(Bluesky.API.App.Bsky.Unspecced.Request.GetSuggestedUsersForExploreQuery.self)
    }
}

extension Bluesky.API.App.Bsky.Unspecced.GetSuggestedUsersForExploreSkeleton: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getSuggestedUsersForExploreSkeleton"
        HTTP.Query.form(Bluesky.API.App.Bsky.Unspecced.Request.GetSuggestedUsersForExploreSkeletonQuery.self)
    }
}

extension Bluesky.API.App.Bsky.Unspecced.GetSuggestedUsersForSeeMore: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getSuggestedUsersForSeeMore"
        HTTP.Query.form(Bluesky.API.App.Bsky.Unspecced.Request.GetSuggestedUsersForSeeMoreQuery.self)
    }
}

extension Bluesky.API.App.Bsky.Unspecced.GetSuggestedUsersForSeeMoreSkeleton: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getSuggestedUsersForSeeMoreSkeleton"
        HTTP.Query.form(Bluesky.API.App.Bsky.Unspecced.Request.GetSuggestedUsersForSeeMoreSkeletonQuery.self)
    }
}

extension Bluesky.API.App.Bsky.Unspecced.GetSuggestedUsersSkeleton: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getSuggestedUsersSkeleton"
        HTTP.Query.form(Bluesky.API.App.Bsky.Unspecced.Request.GetSuggestedUsersSkeletonQuery.self)
    }
}

extension Bluesky.API.App.Bsky.Unspecced.GetSuggestionsSkeleton: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getSuggestionsSkeleton"
        HTTP.Query.form(Bluesky.API.App.Bsky.Unspecced.Request.GetSuggestionsSkeletonQuery.self)
    }
}

extension Bluesky.API.App.Bsky.Unspecced.GetTaggedSuggestions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getTaggedSuggestions"
    }
}

extension Bluesky.API.App.Bsky.Unspecced.GetTrendingTopics: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getTrendingTopics"
        HTTP.Query.form(Bluesky.API.App.Bsky.Unspecced.Request.GetTrendingTopicsQuery.self)
    }
}

extension Bluesky.API.App.Bsky.Unspecced.GetTrends: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getTrends"
        HTTP.Query.form(Bluesky.API.App.Bsky.Unspecced.Request.GetTrendsQuery.self)
    }
}

extension Bluesky.API.App.Bsky.Unspecced.GetTrendsSkeleton: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getTrendsSkeleton"
        HTTP.Query.form(Bluesky.API.App.Bsky.Unspecced.Request.GetTrendsSkeletonQuery.self)
    }
}

extension Bluesky.API.App.Bsky.Unspecced.InitAgeAssurance: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/app.bsky.unspecced.initAgeAssurance"
        HTTP.Body.json(Bluesky.API.App.Bsky.Unspecced.Request.InitAgeAssurance.self)
    }
}

extension Bluesky.API.App.Bsky.Unspecced.SearchActorsSkeleton: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.searchActorsSkeleton"
        HTTP.Query.form(Bluesky.API.App.Bsky.Unspecced.Request.SearchActorsSkeletonQuery.self)
    }
}

extension Bluesky.API.App.Bsky.Unspecced.SearchPostsSkeleton: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.searchPostsSkeleton"
        HTTP.Query.form(Bluesky.API.App.Bsky.Unspecced.Request.SearchPostsSkeletonQuery.self)
    }
}

extension Bluesky.API.App.Bsky.Unspecced.SearchStarterPacksSkeleton: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.searchStarterPacksSkeleton"
        HTTP.Query.form(Bluesky.API.App.Bsky.Unspecced.Request.SearchStarterPacksSkeletonQuery.self)
    }
}

extension Bluesky.API.App.Bsky.Unspecced {
    public enum Request {}
}

extension Bluesky.API.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAtmosphereActivityRecommendationsQuery: Hashable, Sendable, Form.Coded {
        public var viewer: String?
        public var limit: Int64?

        public init(viewer: String? = nil, limit: Int64? = nil) {
            self.viewer = viewer
            self.limit = limit
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAtmosphereAppsQuery: Hashable, Sendable, Form.Coded {
        public var category: String?

        public init(category: String? = nil) {
            self.category = category
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAtmosphereExploreArticleRecommendationsQuery: Hashable, Sendable, Form.Coded {
        public var viewer: String?
        public var limit: Int64?

        public init(viewer: String? = nil, limit: Int64? = nil) {
            self.viewer = viewer
            self.limit = limit
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAtmosphereExploreGalleryRecommendationsQuery: Hashable, Sendable, Form.Coded {
        public var viewer: String?
        public var limit: Int64?

        public init(viewer: String? = nil, limit: Int64? = nil) {
            self.viewer = viewer
            self.limit = limit
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAtmosphereExplorePublicationRecommendationsQuery: Hashable, Sendable, Form.Coded {
        public var viewer: String?
        public var limit: Int64?

        public init(viewer: String? = nil, limit: Int64? = nil) {
            self.viewer = viewer
            self.limit = limit
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAtmosphereExploreTabQuery: Hashable, Sendable, Form.Coded {
        public var langs: [String]?

        public init(langs: [String]? = nil) {
            self.langs = langs
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAtmosphereRecommendationsQuery: Hashable, Sendable, Form.Coded {
        public var kind: String
        public var limit: Int64?
        public var langs: [String]?

        public init(kind: String, limit: Int64? = nil, langs: [String]? = nil) {
            self.kind = kind
            self.limit = limit
            self.langs = langs
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAtmosphereRecommendedActivityQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var langs: [String]?

        public init(limit: Int64? = nil, langs: [String]? = nil) {
            self.limit = limit
            self.langs = langs
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAtmosphereRecordViewQuery: Hashable, Sendable, Form.Coded {
        public var uri: String
        public var cid: String?

        public init(uri: String, cid: String? = nil) {
            self.uri = uri
            self.cid = cid
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAtmosphereRecordViews: Hashable, Sendable, JSON.Coded {
        public var records: [Bluesky.AppBskyUnspeccedGetAtmosphereRecordViewsRecordRef]

        public init(records: [Bluesky.AppBskyUnspeccedGetAtmosphereRecordViewsRecordRef]) {
            self.records = records
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAtmosphereTimelineV2Query: Hashable, Sendable, Form.Coded {
        public var cursor: String?

        public init(cursor: String? = nil) {
            self.cursor = cursor
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetOnboardingSuggestedStarterPacksQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?

        public init(limit: Int64? = nil) {
            self.limit = limit
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetOnboardingSuggestedStarterPacksSkeletonQuery: Hashable, Sendable, Form.Coded {
        public var viewer: String?
        public var limit: Int64?

        public init(viewer: String? = nil, limit: Int64? = nil) {
            self.viewer = viewer
            self.limit = limit
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetOnboardingSuggestedUsersSkeletonQuery: Hashable, Sendable, Form.Coded {
        public var viewer: String?
        public var category: String?
        public var limit: Int64?

        public init(viewer: String? = nil, category: String? = nil, limit: Int64? = nil) {
            self.viewer = viewer
            self.category = category
            self.limit = limit
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetPopularFeedGeneratorsQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var cursor: String?
        public var query: String?

        public init(limit: Int64? = nil, cursor: String? = nil, query: String? = nil) {
            self.limit = limit
            self.cursor = cursor
            self.query = query
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetPostThreadOtherV2Query: Hashable, Sendable, Form.Coded {
        public var anchor: String

        public init(anchor: String) {
            self.anchor = anchor
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetPostThreadV2Query: Hashable, Sendable, Form.Coded {
        public var anchor: String
        public var above: Bool?
        public var below: Int64?
        @Named("branchingFactor")
        public var branchingFactor: Int64?
        public var sort: String?

        public init(anchor: String, above: Bool? = nil, below: Int64? = nil, branchingFactor: Int64? = nil, sort: String? = nil) {
            self.anchor = anchor
            self.above = above
            self.below = below
            self.branchingFactor = branchingFactor
            self.sort = sort
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetSuggestedFeedsQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?

        public init(limit: Int64? = nil) {
            self.limit = limit
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetSuggestedFeedsSkeletonQuery: Hashable, Sendable, Form.Coded {
        public var viewer: String?
        public var limit: Int64?

        public init(viewer: String? = nil, limit: Int64? = nil) {
            self.viewer = viewer
            self.limit = limit
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetSuggestedOnboardingUsersQuery: Hashable, Sendable, Form.Coded {
        public var category: String?
        public var limit: Int64?

        public init(category: String? = nil, limit: Int64? = nil) {
            self.category = category
            self.limit = limit
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetSuggestedStarterPacksQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?

        public init(limit: Int64? = nil) {
            self.limit = limit
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetSuggestedStarterPacksSkeletonQuery: Hashable, Sendable, Form.Coded {
        public var viewer: String?
        public var limit: Int64?

        public init(viewer: String? = nil, limit: Int64? = nil) {
            self.viewer = viewer
            self.limit = limit
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetSuggestedUsersQuery: Hashable, Sendable, Form.Coded {
        public var category: String?
        public var limit: Int64?

        public init(category: String? = nil, limit: Int64? = nil) {
            self.category = category
            self.limit = limit
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetSuggestedUsersForDiscoverQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?

        public init(limit: Int64? = nil) {
            self.limit = limit
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetSuggestedUsersForDiscoverSkeletonQuery: Hashable, Sendable, Form.Coded {
        public var viewer: String?
        public var limit: Int64?

        public init(viewer: String? = nil, limit: Int64? = nil) {
            self.viewer = viewer
            self.limit = limit
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetSuggestedUsersForExploreQuery: Hashable, Sendable, Form.Coded {
        public var category: String?
        public var limit: Int64?

        public init(category: String? = nil, limit: Int64? = nil) {
            self.category = category
            self.limit = limit
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetSuggestedUsersForExploreSkeletonQuery: Hashable, Sendable, Form.Coded {
        public var viewer: String?
        public var category: String?
        public var limit: Int64?

        public init(viewer: String? = nil, category: String? = nil, limit: Int64? = nil) {
            self.viewer = viewer
            self.category = category
            self.limit = limit
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetSuggestedUsersForSeeMoreQuery: Hashable, Sendable, Form.Coded {
        public var category: String?
        public var limit: Int64?

        public init(category: String? = nil, limit: Int64? = nil) {
            self.category = category
            self.limit = limit
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetSuggestedUsersForSeeMoreSkeletonQuery: Hashable, Sendable, Form.Coded {
        public var viewer: String?
        public var category: String?
        public var limit: Int64?

        public init(viewer: String? = nil, category: String? = nil, limit: Int64? = nil) {
            self.viewer = viewer
            self.category = category
            self.limit = limit
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetSuggestedUsersSkeletonQuery: Hashable, Sendable, Form.Coded {
        public var viewer: String?
        public var category: String?
        public var limit: Int64?

        public init(viewer: String? = nil, category: String? = nil, limit: Int64? = nil) {
            self.viewer = viewer
            self.category = category
            self.limit = limit
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetSuggestionsSkeletonQuery: Hashable, Sendable, Form.Coded {
        public var viewer: String?
        public var limit: Int64?
        public var cursor: String?
        @Named("relativeToDid")
        public var relativeToDid: String?

        public init(viewer: String? = nil, limit: Int64? = nil, cursor: String? = nil, relativeToDid: String? = nil) {
            self.viewer = viewer
            self.limit = limit
            self.cursor = cursor
            self.relativeToDid = relativeToDid
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetTrendingTopicsQuery: Hashable, Sendable, Form.Coded {
        public var viewer: String?
        public var limit: Int64?

        public init(viewer: String? = nil, limit: Int64? = nil) {
            self.viewer = viewer
            self.limit = limit
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetTrendsQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?

        public init(limit: Int64? = nil) {
            self.limit = limit
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetTrendsSkeletonQuery: Hashable, Sendable, Form.Coded {
        public var viewer: String?
        public var limit: Int64?

        public init(viewer: String? = nil, limit: Int64? = nil) {
            self.viewer = viewer
            self.limit = limit
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InitAgeAssurance: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var language: String
        @Named("countryCode")
        public var countryCode: String

        public init(email: String, language: String, countryCode: String) {
            self.email = email
            self.language = language
            self.countryCode = countryCode
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SearchActorsSkeletonQuery: Hashable, Sendable, Form.Coded {
        public var q: String
        public var viewer: String?
        public var typeahead: Bool?
        public var limit: Int64?
        public var cursor: String?

        public init(q: String, viewer: String? = nil, typeahead: Bool? = nil, limit: Int64? = nil, cursor: String? = nil) {
            self.q = q
            self.viewer = viewer
            self.typeahead = typeahead
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SearchPostsSkeletonQuery: Hashable, Sendable, Form.Coded {
        public var q: String
        public var sort: String?
        public var since: String?
        public var until: String?
        public var mentions: String?
        public var author: String?
        public var lang: String?
        public var domain: String?
        public var url: String?
        public var tag: [String]?
        public var viewer: String?
        public var limit: Int64?
        public var cursor: String?

        public init(
            q: String,
            sort: String? = nil,
            since: String? = nil,
            until: String? = nil,
            mentions: String? = nil,
            author: String? = nil,
            lang: String? = nil,
            domain: String? = nil,
            url: String? = nil,
            tag: [String]? = nil,
            viewer: String? = nil,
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
            self.viewer = viewer
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SearchStarterPacksSkeletonQuery: Hashable, Sendable, Form.Coded {
        public var q: String
        public var viewer: String?
        public var limit: Int64?
        public var cursor: String?

        public init(q: String, viewer: String? = nil, limit: Int64? = nil, cursor: String? = nil) {
            self.q = q
            self.viewer = viewer
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced {
    public enum Reply {}
}

extension Bluesky.API.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAtmosphereActivityRecommendations: Hashable, Sendable, JSON.Coded {
        public var items: [Bluesky.AppBskyUnspeccedGetAtmosphereActivityRecommendationsItem]
        @Named("recIdStr")
        public var recIdStr: String

        public init(items: [Bluesky.AppBskyUnspeccedGetAtmosphereActivityRecommendationsItem], recIdStr: String) {
            self.items = items
            self.recIdStr = recIdStr
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAtmosphereApps: Hashable, Sendable, JSON.Coded {
        public var apps: [Bluesky.AppBskyUnspeccedGetAtmosphereAppsAppCard]

        public init(apps: [Bluesky.AppBskyUnspeccedGetAtmosphereAppsAppCard]) {
            self.apps = apps
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAtmosphereExploreArticleRecommendations: Hashable, Sendable, JSON.Coded {
        public var articles: [Bluesky.AppBskyUnspeccedGetAtmosphereExploreArticleRecommendationsArticle]
        @Named("recIdStr")
        public var recIdStr: String

        public init(articles: [Bluesky.AppBskyUnspeccedGetAtmosphereExploreArticleRecommendationsArticle], recIdStr: String) {
            self.articles = articles
            self.recIdStr = recIdStr
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAtmosphereExploreGalleryRecommendations: Hashable, Sendable, JSON.Coded {
        public var galleries: [Bluesky.AppBskyUnspeccedGetAtmosphereExploreGalleryRecommendationsGallery]
        @Named("recIdStr")
        public var recIdStr: String

        public init(galleries: [Bluesky.AppBskyUnspeccedGetAtmosphereExploreGalleryRecommendationsGallery], recIdStr: String) {
            self.galleries = galleries
            self.recIdStr = recIdStr
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAtmosphereExplorePublicationRecommendations: Hashable, Sendable, JSON.Coded {
        public var publications: [Bluesky.AppBskyUnspeccedGetAtmosphereExplorePublicationRecommendationsPublication]
        @Named("recIdStr")
        public var recIdStr: String

        public init(publications: [Bluesky.AppBskyUnspeccedGetAtmosphereExplorePublicationRecommendationsPublication], recIdStr: String) {
            self.publications = publications
            self.recIdStr = recIdStr
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAtmosphereExploreTab: Hashable, Sendable, JSON.Coded {
        public var articles: Bluesky.AppBskyUnspeccedGetAtmosphereExploreTabArticleList
        public var publications: Bluesky.AppBskyUnspeccedGetAtmosphereExploreTabPublicationList
        public var photos: Bluesky.AppBskyUnspeccedGetAtmosphereExploreTabGalleryList
        public var livestreams: Bluesky.AppBskyUnspeccedGetAtmosphereExploreTabLivestreamList
        public var apps: [Bluesky.AppBskyUnspeccedGetAtmosphereExploreTabAppCard]
        @Named("announcementBanner")
        public var announcementBanner: Bluesky.AppBskyUnspeccedGetAtmosphereExploreTabAnnouncementBanner?

        public init(
            articles: Bluesky.AppBskyUnspeccedGetAtmosphereExploreTabArticleList,
            publications: Bluesky.AppBskyUnspeccedGetAtmosphereExploreTabPublicationList,
            photos: Bluesky.AppBskyUnspeccedGetAtmosphereExploreTabGalleryList,
            livestreams: Bluesky.AppBskyUnspeccedGetAtmosphereExploreTabLivestreamList,
            apps: [Bluesky.AppBskyUnspeccedGetAtmosphereExploreTabAppCard],
            announcementBanner: Bluesky.AppBskyUnspeccedGetAtmosphereExploreTabAnnouncementBanner? = nil
        ) {
            self.articles = articles
            self.publications = publications
            self.photos = photos
            self.livestreams = livestreams
            self.apps = apps
            self.announcementBanner = announcementBanner
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAtmosphereRecommendations: Hashable, Sendable, JSON.Coded {
        public var items: [Bluesky.AppBskyUnspeccedGetAtmosphereRecommendationsItem]
        @Named("recIdStr")
        public var recIdStr: String
        @Named("feedUri")
        public var feedUri: String
        @Named("feedDid")
        public var feedDid: String

        public init(items: [Bluesky.AppBskyUnspeccedGetAtmosphereRecommendationsItem], recIdStr: String, feedUri: String, feedDid: String) {
            self.items = items
            self.recIdStr = recIdStr
            self.feedUri = feedUri
            self.feedDid = feedDid
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAtmosphereRecommendedActivity: Hashable, Sendable, JSON.Coded {
        public var items: [Bluesky.AppBskyUnspeccedGetAtmosphereRecommendedActivityItem]
        @Named("recIdStr")
        public var recIdStr: String
        @Named("feedUri")
        public var feedUri: String?
        @Named("feedDid")
        public var feedDid: String?

        public init(items: [Bluesky.AppBskyUnspeccedGetAtmosphereRecommendedActivityItem], recIdStr: String, feedUri: String? = nil, feedDid: String? = nil) {
            self.items = items
            self.recIdStr = recIdStr
            self.feedUri = feedUri
            self.feedDid = feedDid
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAtmosphereRecordView: Hashable, Sendable, JSON.Coded {
        public var view: Bluesky.API.App.Bsky.Unspecced.Reply.GetAtmosphereRecordView.View?
        @Named("associatedRefs")
        public var associatedRefs: [Bluesky.ComAtprotoRepoStrongRef]?
        @Named("associatedRecords")
        public var associatedRecords: [JSON]?

        public init(view: Bluesky.API.App.Bsky.Unspecced.Reply.GetAtmosphereRecordView.View? = nil, associatedRefs: [Bluesky.ComAtprotoRepoStrongRef]? = nil, associatedRecords: [JSON]? = nil) {
            self.view = view
            self.associatedRefs = associatedRefs
            self.associatedRecords = associatedRecords
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAtmosphereRecordViews: Hashable, Sendable, JSON.Coded {
        public var views: [Bluesky.AppBskyUnspeccedGetAtmosphereRecordViewsRecordView]

        public init(views: [Bluesky.AppBskyUnspeccedGetAtmosphereRecordViewsRecordView]) {
            self.views = views
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAtmosphereTimelineV2: Hashable, Sendable, JSON.Coded {
        public var feed: [Bluesky.API.App.Bsky.Unspecced.Reply.GetAtmosphereTimelineV2.Feed]
        @Named("relatedViews")
        public var relatedViews: [Bluesky.AppBskyActorDefsProfileViewBasicMember]
        public var cursor: String?

        public init(feed: [Bluesky.API.App.Bsky.Unspecced.Reply.GetAtmosphereTimelineV2.Feed], relatedViews: [Bluesky.AppBskyActorDefsProfileViewBasicMember], cursor: String? = nil) {
            self.feed = feed
            self.relatedViews = relatedViews
            self.cursor = cursor
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetConfig: Hashable, Sendable, JSON.Coded {
        @Named("checkEmailConfirmed")
        public var checkEmailConfirmed: Bool?
        @Named("liveNow")
        public var liveNow: [Bluesky.AppBskyUnspeccedGetConfigLiveNowConfig]?

        public init(checkEmailConfirmed: Bool? = nil, liveNow: [Bluesky.AppBskyUnspeccedGetConfigLiveNowConfig]? = nil) {
            self.checkEmailConfirmed = checkEmailConfirmed
            self.liveNow = liveNow
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetOnboardingSuggestedStarterPacks: Hashable, Sendable, JSON.Coded {
        @Named("starterPacks")
        public var starterPacks: [Bluesky.AppBskyGraphDefsStarterPackView]
        @Named("recIdStr")
        public var recIdStr: String?

        public init(starterPacks: [Bluesky.AppBskyGraphDefsStarterPackView], recIdStr: String? = nil) {
            self.starterPacks = starterPacks
            self.recIdStr = recIdStr
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetOnboardingSuggestedStarterPacksSkeleton: Hashable, Sendable, JSON.Coded {
        @Named("starterPacks")
        public var starterPacks: [String]
        @Named("recIdStr")
        public var recIdStr: String?

        public init(starterPacks: [String], recIdStr: String? = nil) {
            self.starterPacks = starterPacks
            self.recIdStr = recIdStr
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetOnboardingSuggestedUsersSkeleton: Hashable, Sendable, JSON.Coded {
        public var dids: [String]
        @Named("recId")
        public var recId: String?
        @Named("recIdStr")
        public var recIdStr: String?

        public init(dids: [String], recId: String? = nil, recIdStr: String? = nil) {
            self.dids = dids
            self.recId = recId
            self.recIdStr = recIdStr
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPopularFeedGenerators: Hashable, Sendable, JSON.Coded {
        public var feeds: [Bluesky.AppBskyFeedDefsGeneratorView]
        public var cursor: String?

        public init(feeds: [Bluesky.AppBskyFeedDefsGeneratorView], cursor: String? = nil) {
            self.feeds = feeds
            self.cursor = cursor
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPostThreadOtherV2: Hashable, Sendable, JSON.Coded {
        public var thread: [Bluesky.AppBskyUnspeccedGetPostThreadOtherV2ThreadItem]

        public init(thread: [Bluesky.AppBskyUnspeccedGetPostThreadOtherV2ThreadItem]) {
            self.thread = thread
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPostThreadV2: Hashable, Sendable, JSON.Coded {
        public var thread: [Bluesky.AppBskyUnspeccedGetPostThreadV2ThreadItem]
        @Named("hasOtherReplies")
        public var hasOtherReplies: Bool
        public var threadgate: Bluesky.AppBskyFeedDefsThreadgateView?

        public init(thread: [Bluesky.AppBskyUnspeccedGetPostThreadV2ThreadItem], hasOtherReplies: Bool, threadgate: Bluesky.AppBskyFeedDefsThreadgateView? = nil) {
            self.thread = thread
            self.hasOtherReplies = hasOtherReplies
            self.threadgate = threadgate
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSuggestedFeeds: Hashable, Sendable, JSON.Coded {
        public var feeds: [Bluesky.AppBskyFeedDefsGeneratorView]
        @Named("recIdStr")
        public var recIdStr: String?

        public init(feeds: [Bluesky.AppBskyFeedDefsGeneratorView], recIdStr: String? = nil) {
            self.feeds = feeds
            self.recIdStr = recIdStr
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSuggestedFeedsSkeleton: Hashable, Sendable, JSON.Coded {
        public var feeds: [String]
        @Named("recIdStr")
        public var recIdStr: String?

        public init(feeds: [String], recIdStr: String? = nil) {
            self.feeds = feeds
            self.recIdStr = recIdStr
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSuggestedOnboardingUsers: Hashable, Sendable, JSON.Coded {
        public var actors: [Bluesky.AppBskyActorDefsProfileView]
        @Named("recId")
        public var recId: String?
        @Named("recIdStr")
        public var recIdStr: String?

        public init(actors: [Bluesky.AppBskyActorDefsProfileView], recId: String? = nil, recIdStr: String? = nil) {
            self.actors = actors
            self.recId = recId
            self.recIdStr = recIdStr
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSuggestedStarterPacks: Hashable, Sendable, JSON.Coded {
        @Named("starterPacks")
        public var starterPacks: [Bluesky.AppBskyGraphDefsStarterPackView]
        @Named("recIdStr")
        public var recIdStr: String?

        public init(starterPacks: [Bluesky.AppBskyGraphDefsStarterPackView], recIdStr: String? = nil) {
            self.starterPacks = starterPacks
            self.recIdStr = recIdStr
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSuggestedStarterPacksSkeleton: Hashable, Sendable, JSON.Coded {
        @Named("starterPacks")
        public var starterPacks: [String]
        @Named("recIdStr")
        public var recIdStr: String?

        public init(starterPacks: [String], recIdStr: String? = nil) {
            self.starterPacks = starterPacks
            self.recIdStr = recIdStr
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSuggestedUsers: Hashable, Sendable, JSON.Coded {
        public var actors: [Bluesky.AppBskyActorDefsProfileView]
        @Named("recId")
        public var recId: String?
        @Named("recIdStr")
        public var recIdStr: String?

        public init(actors: [Bluesky.AppBskyActorDefsProfileView], recId: String? = nil, recIdStr: String? = nil) {
            self.actors = actors
            self.recId = recId
            self.recIdStr = recIdStr
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSuggestedUsersForDiscover: Hashable, Sendable, JSON.Coded {
        public var actors: [Bluesky.AppBskyActorDefsProfileView]
        @Named("recIdStr")
        public var recIdStr: String?

        public init(actors: [Bluesky.AppBskyActorDefsProfileView], recIdStr: String? = nil) {
            self.actors = actors
            self.recIdStr = recIdStr
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSuggestedUsersForDiscoverSkeleton: Hashable, Sendable, JSON.Coded {
        public var dids: [String]
        @Named("recIdStr")
        public var recIdStr: String?

        public init(dids: [String], recIdStr: String? = nil) {
            self.dids = dids
            self.recIdStr = recIdStr
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSuggestedUsersForExplore: Hashable, Sendable, JSON.Coded {
        public var actors: [Bluesky.AppBskyActorDefsProfileView]
        @Named("recIdStr")
        public var recIdStr: String?

        public init(actors: [Bluesky.AppBskyActorDefsProfileView], recIdStr: String? = nil) {
            self.actors = actors
            self.recIdStr = recIdStr
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSuggestedUsersForExploreSkeleton: Hashable, Sendable, JSON.Coded {
        public var dids: [String]
        @Named("recIdStr")
        public var recIdStr: String?

        public init(dids: [String], recIdStr: String? = nil) {
            self.dids = dids
            self.recIdStr = recIdStr
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSuggestedUsersForSeeMore: Hashable, Sendable, JSON.Coded {
        public var actors: [Bluesky.AppBskyActorDefsProfileView]
        @Named("recIdStr")
        public var recIdStr: String?

        public init(actors: [Bluesky.AppBskyActorDefsProfileView], recIdStr: String? = nil) {
            self.actors = actors
            self.recIdStr = recIdStr
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSuggestedUsersForSeeMoreSkeleton: Hashable, Sendable, JSON.Coded {
        public var dids: [String]
        @Named("recIdStr")
        public var recIdStr: String?

        public init(dids: [String], recIdStr: String? = nil) {
            self.dids = dids
            self.recIdStr = recIdStr
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSuggestedUsersSkeleton: Hashable, Sendable, JSON.Coded {
        public var dids: [String]
        @Named("recId")
        public var recId: String?
        @Named("recIdStr")
        public var recIdStr: String?

        public init(dids: [String], recId: String? = nil, recIdStr: String? = nil) {
            self.dids = dids
            self.recId = recId
            self.recIdStr = recIdStr
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSuggestionsSkeleton: Hashable, Sendable, JSON.Coded {
        public var actors: [Bluesky.AppBskyUnspeccedDefsSkeletonSearchActor]
        public var cursor: String?
        @Named("relativeToDid")
        public var relativeToDid: String?
        @Named("recId")
        public var recId: Int64?
        @Named("recIdStr")
        public var recIdStr: String?

        public init(actors: [Bluesky.AppBskyUnspeccedDefsSkeletonSearchActor], cursor: String? = nil, relativeToDid: String? = nil, recId: Int64? = nil, recIdStr: String? = nil) {
            self.actors = actors
            self.cursor = cursor
            self.relativeToDid = relativeToDid
            self.recId = recId
            self.recIdStr = recIdStr
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTaggedSuggestions: Hashable, Sendable, JSON.Coded {
        public var suggestions: [Bluesky.AppBskyUnspeccedGetTaggedSuggestionsSuggestion]

        public init(suggestions: [Bluesky.AppBskyUnspeccedGetTaggedSuggestionsSuggestion]) {
            self.suggestions = suggestions
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTrendingTopics: Hashable, Sendable, JSON.Coded {
        public var topics: [Bluesky.AppBskyUnspeccedDefsTrendingTopic]
        public var suggested: [Bluesky.AppBskyUnspeccedDefsTrendingTopic]

        public init(topics: [Bluesky.AppBskyUnspeccedDefsTrendingTopic], suggested: [Bluesky.AppBskyUnspeccedDefsTrendingTopic]) {
            self.topics = topics
            self.suggested = suggested
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTrends: Hashable, Sendable, JSON.Coded {
        public var trends: [Bluesky.AppBskyUnspeccedDefsTrendView]
        @Named("recIdStr")
        public var recIdStr: String?

        public init(trends: [Bluesky.AppBskyUnspeccedDefsTrendView], recIdStr: String? = nil) {
            self.trends = trends
            self.recIdStr = recIdStr
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTrendsSkeleton: Hashable, Sendable, JSON.Coded {
        public var trends: [Bluesky.AppBskyUnspeccedDefsSkeletonTrend]
        @Named("recIdStr")
        public var recIdStr: String?

        public init(trends: [Bluesky.AppBskyUnspeccedDefsSkeletonTrend], recIdStr: String? = nil) {
            self.trends = trends
            self.recIdStr = recIdStr
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchActorsSkeleton: Hashable, Sendable, JSON.Coded {
        public var actors: [Bluesky.AppBskyUnspeccedDefsSkeletonSearchActor]
        public var cursor: String?
        @Named("hitsTotal")
        public var hitsTotal: Int64?

        public init(actors: [Bluesky.AppBskyUnspeccedDefsSkeletonSearchActor], cursor: String? = nil, hitsTotal: Int64? = nil) {
            self.actors = actors
            self.cursor = cursor
            self.hitsTotal = hitsTotal
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchPostsSkeleton: Hashable, Sendable, JSON.Coded {
        public var posts: [Bluesky.AppBskyUnspeccedDefsSkeletonSearchPost]
        public var cursor: String?
        @Named("hitsTotal")
        public var hitsTotal: Int64?

        public init(posts: [Bluesky.AppBskyUnspeccedDefsSkeletonSearchPost], cursor: String? = nil, hitsTotal: Int64? = nil) {
            self.posts = posts
            self.cursor = cursor
            self.hitsTotal = hitsTotal
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchStarterPacksSkeleton: Hashable, Sendable, JSON.Coded {
        @Named("starterPacks")
        public var starterPacks: [Bluesky.AppBskyUnspeccedDefsSkeletonSearchStarterPack]
        public var cursor: String?
        @Named("hitsTotal")
        public var hitsTotal: Int64?

        public init(starterPacks: [Bluesky.AppBskyUnspeccedDefsSkeletonSearchStarterPack], cursor: String? = nil, hitsTotal: Int64? = nil) {
            self.starterPacks = starterPacks
            self.cursor = cursor
            self.hitsTotal = hitsTotal
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Reply.GetAtmosphereRecordView {
    public enum View: Hashable, Sendable, JSON.Coded {
        indirect case appBskyEmbedExternalViewArticleMember(Bluesky.AppBskyEmbedExternalViewArticleMember)
        indirect case appBskyEmbedExternalViewArticlePublicationMember(Bluesky.AppBskyEmbedExternalViewArticlePublicationMember)
        indirect case appBskyEmbedExternalViewGalleryMember(Bluesky.AppBskyEmbedExternalViewGalleryMember)
        indirect case appBskyEmbedExternalViewLivestreamMember(Bluesky.AppBskyEmbedExternalViewLivestreamMember)
        case other(JSON)
        public static var coder: Bluesky.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["$type"] == .string("app.bsky.embed.external#viewGallery") {
                        return .appBskyEmbedExternalViewGalleryMember(try Bluesky.AppBskyEmbedExternalViewGalleryMember.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("app.bsky.embed.external#viewLivestream") {
                        return .appBskyEmbedExternalViewLivestreamMember(try Bluesky.AppBskyEmbedExternalViewLivestreamMember.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("app.bsky.embed.external#viewArticle") {
                        return .appBskyEmbedExternalViewArticleMember(try Bluesky.AppBskyEmbedExternalViewArticleMember.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("app.bsky.embed.external#viewArticlePublication") {
                        return .appBskyEmbedExternalViewArticlePublicationMember(try Bluesky.AppBskyEmbedExternalViewArticlePublicationMember.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .appBskyEmbedExternalViewArticleMember(let value): try Bluesky.AppBskyEmbedExternalViewArticleMember.coder.json(value)
                    case .appBskyEmbedExternalViewArticlePublicationMember(let value): try Bluesky.AppBskyEmbedExternalViewArticlePublicationMember.coder.json(value)
                    case .appBskyEmbedExternalViewGalleryMember(let value): try Bluesky.AppBskyEmbedExternalViewGalleryMember.coder.json(value)
                    case .appBskyEmbedExternalViewLivestreamMember(let value): try Bluesky.AppBskyEmbedExternalViewLivestreamMember.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Bluesky.API.App.Bsky.Unspecced.Reply.GetAtmosphereTimelineV2 {
    public enum Feed: Hashable, Sendable, JSON.Coded {
        indirect case appBskyUnspeccedGetAtmosphereTimelineV2ActivityItem(Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivityItem)
        indirect case appBskyUnspeccedGetAtmosphereTimelineV2ActivityActorGroup(Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivityActorGroup)
        indirect case appBskyUnspeccedGetAtmosphereTimelineV2ActivitySubjectGroup(Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivitySubjectGroup)
        case other(JSON)
        public static var coder: Bluesky.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["$type"] == .string("app.bsky.unspecced.getAtmosphereTimelineV2#activityItem") {
                        return .appBskyUnspeccedGetAtmosphereTimelineV2ActivityItem(try Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivityItem.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("app.bsky.unspecced.getAtmosphereTimelineV2#activityActorGroup") {
                        return .appBskyUnspeccedGetAtmosphereTimelineV2ActivityActorGroup(try Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivityActorGroup.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("app.bsky.unspecced.getAtmosphereTimelineV2#activitySubjectGroup") {
                        return .appBskyUnspeccedGetAtmosphereTimelineV2ActivitySubjectGroup(try Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivitySubjectGroup.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .appBskyUnspeccedGetAtmosphereTimelineV2ActivityItem(let value): try Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivityItem.coder.json(value)
                    case .appBskyUnspeccedGetAtmosphereTimelineV2ActivityActorGroup(let value): try Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivityActorGroup.coder.json(value)
                    case .appBskyUnspeccedGetAtmosphereTimelineV2ActivitySubjectGroup(let value): try Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivitySubjectGroup.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
