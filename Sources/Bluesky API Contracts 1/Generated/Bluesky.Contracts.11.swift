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
    public struct Unspecced: Unspecced.Interface, Sendable {
        public protocol Interface {
            func getAgeAssuranceState() async throws(Bluesky.Failure) -> Bluesky.AppBskyUnspeccedDefsAgeAssuranceState
            func getAtmosphereActivityRecommendations(
                _ query: BlueskyContracts1.App.Bsky.Unspecced.Request.GetAtmosphereActivityRecommendationsQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetAtmosphereActivityRecommendations
            func getAtmosphereApps(
                _ query: BlueskyContracts1.App.Bsky.Unspecced.Request.GetAtmosphereAppsQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetAtmosphereApps
            func getAtmosphereExploreArticleRecommendations(
                _ query: BlueskyContracts1.App.Bsky.Unspecced.Request.GetAtmosphereExploreArticleRecommendationsQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetAtmosphereExploreArticleRecommendations
            func getAtmosphereExploreGalleryRecommendations(
                _ query: BlueskyContracts1.App.Bsky.Unspecced.Request.GetAtmosphereExploreGalleryRecommendationsQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetAtmosphereExploreGalleryRecommendations
            func getAtmosphereExplorePublicationRecommendations(
                _ query: BlueskyContracts1.App.Bsky.Unspecced.Request.GetAtmosphereExplorePublicationRecommendationsQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetAtmosphereExplorePublicationRecommendations
            func getAtmosphereExploreTab(
                _ query: BlueskyContracts1.App.Bsky.Unspecced.Request.GetAtmosphereExploreTabQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetAtmosphereExploreTab
            func getAtmosphereRecommendations(
                _ query: BlueskyContracts1.App.Bsky.Unspecced.Request.GetAtmosphereRecommendationsQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetAtmosphereRecommendations
            func getAtmosphereRecommendedActivity(
                _ query: BlueskyContracts1.App.Bsky.Unspecced.Request.GetAtmosphereRecommendedActivityQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetAtmosphereRecommendedActivity
            func getAtmosphereRecordView(
                _ query: BlueskyContracts1.App.Bsky.Unspecced.Request.GetAtmosphereRecordViewQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetAtmosphereRecordView
            func getAtmosphereRecordViews(
                _ request: BlueskyContracts1.App.Bsky.Unspecced.Request.GetAtmosphereRecordViews
            ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetAtmosphereRecordViews
            func getAtmosphereTimelineV2(
                _ query: BlueskyContracts1.App.Bsky.Unspecced.Request.GetAtmosphereTimelineV2Query
            ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetAtmosphereTimelineV2
            func getConfig() async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetConfig
            func getOnboardingSuggestedStarterPacks(
                _ query: BlueskyContracts1.App.Bsky.Unspecced.Request.GetOnboardingSuggestedStarterPacksQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetOnboardingSuggestedStarterPacks
            func getOnboardingSuggestedStarterPacksSkeleton(
                _ query: BlueskyContracts1.App.Bsky.Unspecced.Request.GetOnboardingSuggestedStarterPacksSkeletonQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetOnboardingSuggestedStarterPacksSkeleton
            func getOnboardingSuggestedUsersSkeleton(
                _ query: BlueskyContracts1.App.Bsky.Unspecced.Request.GetOnboardingSuggestedUsersSkeletonQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetOnboardingSuggestedUsersSkeleton
            func getPopularFeedGenerators(
                _ query: BlueskyContracts1.App.Bsky.Unspecced.Request.GetPopularFeedGeneratorsQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetPopularFeedGenerators
            func getPostThreadOtherV2(
                _ query: BlueskyContracts1.App.Bsky.Unspecced.Request.GetPostThreadOtherV2Query
            ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetPostThreadOtherV2
            func getPostThreadV2(_ query: BlueskyContracts1.App.Bsky.Unspecced.Request.GetPostThreadV2Query) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetPostThreadV2
            func getSuggestedFeeds(
                _ query: BlueskyContracts1.App.Bsky.Unspecced.Request.GetSuggestedFeedsQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetSuggestedFeeds
            func getSuggestedFeedsSkeleton(
                _ query: BlueskyContracts1.App.Bsky.Unspecced.Request.GetSuggestedFeedsSkeletonQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetSuggestedFeedsSkeleton
            func getSuggestedOnboardingUsers(
                _ query: BlueskyContracts1.App.Bsky.Unspecced.Request.GetSuggestedOnboardingUsersQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetSuggestedOnboardingUsers
            func getSuggestedStarterPacks(
                _ query: BlueskyContracts1.App.Bsky.Unspecced.Request.GetSuggestedStarterPacksQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetSuggestedStarterPacks
            func getSuggestedStarterPacksSkeleton(
                _ query: BlueskyContracts1.App.Bsky.Unspecced.Request.GetSuggestedStarterPacksSkeletonQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetSuggestedStarterPacksSkeleton
            func getSuggestedUsers(
                _ query: BlueskyContracts1.App.Bsky.Unspecced.Request.GetSuggestedUsersQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetSuggestedUsers
            func getSuggestedUsersForDiscover(
                _ query: BlueskyContracts1.App.Bsky.Unspecced.Request.GetSuggestedUsersForDiscoverQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetSuggestedUsersForDiscover
            func getSuggestedUsersForDiscoverSkeleton(
                _ query: BlueskyContracts1.App.Bsky.Unspecced.Request.GetSuggestedUsersForDiscoverSkeletonQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetSuggestedUsersForDiscoverSkeleton
            func getSuggestedUsersForExplore(
                _ query: BlueskyContracts1.App.Bsky.Unspecced.Request.GetSuggestedUsersForExploreQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetSuggestedUsersForExplore
            func getSuggestedUsersForExploreSkeleton(
                _ query: BlueskyContracts1.App.Bsky.Unspecced.Request.GetSuggestedUsersForExploreSkeletonQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetSuggestedUsersForExploreSkeleton
            func getSuggestedUsersForSeeMore(
                _ query: BlueskyContracts1.App.Bsky.Unspecced.Request.GetSuggestedUsersForSeeMoreQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetSuggestedUsersForSeeMore
            func getSuggestedUsersForSeeMoreSkeleton(
                _ query: BlueskyContracts1.App.Bsky.Unspecced.Request.GetSuggestedUsersForSeeMoreSkeletonQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetSuggestedUsersForSeeMoreSkeleton
            func getSuggestedUsersSkeleton(
                _ query: BlueskyContracts1.App.Bsky.Unspecced.Request.GetSuggestedUsersSkeletonQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetSuggestedUsersSkeleton
            func getSuggestionsSkeleton(
                _ query: BlueskyContracts1.App.Bsky.Unspecced.Request.GetSuggestionsSkeletonQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetSuggestionsSkeleton
            func getTaggedSuggestions() async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetTaggedSuggestions
            func getTrendingTopics(
                _ query: BlueskyContracts1.App.Bsky.Unspecced.Request.GetTrendingTopicsQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetTrendingTopics
            func getTrends(_ query: BlueskyContracts1.App.Bsky.Unspecced.Request.GetTrendsQuery) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetTrends
            func getTrendsSkeleton(
                _ query: BlueskyContracts1.App.Bsky.Unspecced.Request.GetTrendsSkeletonQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.GetTrendsSkeleton
            func initAgeAssurance(_ request: BlueskyContracts1.App.Bsky.Unspecced.Request.InitAgeAssurance) async throws(Bluesky.Failure) -> Bluesky.AppBskyUnspeccedDefsAgeAssuranceState
            func searchActorsSkeleton(
                _ query: BlueskyContracts1.App.Bsky.Unspecced.Request.SearchActorsSkeletonQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.SearchActorsSkeleton
            func searchPostsSkeleton(
                _ query: BlueskyContracts1.App.Bsky.Unspecced.Request.SearchPostsSkeletonQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.SearchPostsSkeleton
            func searchStarterPacksSkeleton(
                _ query: BlueskyContracts1.App.Bsky.Unspecced.Request.SearchStarterPacksSkeletonQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Unspecced.Reply.SearchStarterPacksSkeleton
        }
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced: HTTP.Interface {}

extension BlueskyContracts1.App.Bsky.Unspecced.GetAgeAssuranceState: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getAgeAssuranceState"
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.GetAtmosphereActivityRecommendations: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getAtmosphereActivityRecommendations"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Unspecced.Request.GetAtmosphereActivityRecommendationsQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.GetAtmosphereApps: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getAtmosphereApps"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Unspecced.Request.GetAtmosphereAppsQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.GetAtmosphereExploreArticleRecommendations: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getAtmosphereExploreArticleRecommendations"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Unspecced.Request.GetAtmosphereExploreArticleRecommendationsQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.GetAtmosphereExploreGalleryRecommendations: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getAtmosphereExploreGalleryRecommendations"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Unspecced.Request.GetAtmosphereExploreGalleryRecommendationsQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.GetAtmosphereExplorePublicationRecommendations: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getAtmosphereExplorePublicationRecommendations"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Unspecced.Request.GetAtmosphereExplorePublicationRecommendationsQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.GetAtmosphereExploreTab: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getAtmosphereExploreTab"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Unspecced.Request.GetAtmosphereExploreTabQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.GetAtmosphereRecommendations: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getAtmosphereRecommendations"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Unspecced.Request.GetAtmosphereRecommendationsQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.GetAtmosphereRecommendedActivity: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getAtmosphereRecommendedActivity"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Unspecced.Request.GetAtmosphereRecommendedActivityQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.GetAtmosphereRecordView: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getAtmosphereRecordView"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Unspecced.Request.GetAtmosphereRecordViewQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.GetAtmosphereRecordViews: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/app.bsky.unspecced.getAtmosphereRecordViews"
        HTTP.Body.json(BlueskyContracts1.App.Bsky.Unspecced.Request.GetAtmosphereRecordViews.self)
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.GetAtmosphereTimelineV2: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getAtmosphereTimelineV2"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Unspecced.Request.GetAtmosphereTimelineV2Query.self)
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.GetConfig: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getConfig"
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.GetOnboardingSuggestedStarterPacks: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getOnboardingSuggestedStarterPacks"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Unspecced.Request.GetOnboardingSuggestedStarterPacksQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.GetOnboardingSuggestedStarterPacksSkeleton: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getOnboardingSuggestedStarterPacksSkeleton"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Unspecced.Request.GetOnboardingSuggestedStarterPacksSkeletonQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.GetOnboardingSuggestedUsersSkeleton: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getOnboardingSuggestedUsersSkeleton"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Unspecced.Request.GetOnboardingSuggestedUsersSkeletonQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.GetPopularFeedGenerators: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getPopularFeedGenerators"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Unspecced.Request.GetPopularFeedGeneratorsQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.GetPostThreadOtherV2: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getPostThreadOtherV2"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Unspecced.Request.GetPostThreadOtherV2Query.self)
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.GetPostThreadV2: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getPostThreadV2"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Unspecced.Request.GetPostThreadV2Query.self)
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.GetSuggestedFeeds: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getSuggestedFeeds"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Unspecced.Request.GetSuggestedFeedsQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.GetSuggestedFeedsSkeleton: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getSuggestedFeedsSkeleton"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Unspecced.Request.GetSuggestedFeedsSkeletonQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.GetSuggestedOnboardingUsers: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getSuggestedOnboardingUsers"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Unspecced.Request.GetSuggestedOnboardingUsersQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.GetSuggestedStarterPacks: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getSuggestedStarterPacks"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Unspecced.Request.GetSuggestedStarterPacksQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.GetSuggestedStarterPacksSkeleton: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getSuggestedStarterPacksSkeleton"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Unspecced.Request.GetSuggestedStarterPacksSkeletonQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.GetSuggestedUsers: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getSuggestedUsers"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Unspecced.Request.GetSuggestedUsersQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.GetSuggestedUsersForDiscover: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getSuggestedUsersForDiscover"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Unspecced.Request.GetSuggestedUsersForDiscoverQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.GetSuggestedUsersForDiscoverSkeleton: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getSuggestedUsersForDiscoverSkeleton"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Unspecced.Request.GetSuggestedUsersForDiscoverSkeletonQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.GetSuggestedUsersForExplore: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getSuggestedUsersForExplore"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Unspecced.Request.GetSuggestedUsersForExploreQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.GetSuggestedUsersForExploreSkeleton: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getSuggestedUsersForExploreSkeleton"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Unspecced.Request.GetSuggestedUsersForExploreSkeletonQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.GetSuggestedUsersForSeeMore: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getSuggestedUsersForSeeMore"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Unspecced.Request.GetSuggestedUsersForSeeMoreQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.GetSuggestedUsersForSeeMoreSkeleton: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getSuggestedUsersForSeeMoreSkeleton"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Unspecced.Request.GetSuggestedUsersForSeeMoreSkeletonQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.GetSuggestedUsersSkeleton: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getSuggestedUsersSkeleton"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Unspecced.Request.GetSuggestedUsersSkeletonQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.GetSuggestionsSkeleton: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getSuggestionsSkeleton"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Unspecced.Request.GetSuggestionsSkeletonQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.GetTaggedSuggestions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getTaggedSuggestions"
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.GetTrendingTopics: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getTrendingTopics"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Unspecced.Request.GetTrendingTopicsQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.GetTrends: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getTrends"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Unspecced.Request.GetTrendsQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.GetTrendsSkeleton: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.getTrendsSkeleton"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Unspecced.Request.GetTrendsSkeletonQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.InitAgeAssurance: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/app.bsky.unspecced.initAgeAssurance"
        HTTP.Body.json(BlueskyContracts1.App.Bsky.Unspecced.Request.InitAgeAssurance.self)
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.SearchActorsSkeleton: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.searchActorsSkeleton"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Unspecced.Request.SearchActorsSkeletonQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.SearchPostsSkeleton: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.searchPostsSkeleton"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Unspecced.Request.SearchPostsSkeletonQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.SearchStarterPacksSkeleton: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.unspecced.searchStarterPacksSkeleton"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Unspecced.Request.SearchStarterPacksSkeletonQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced {
    public enum Request {}
}

extension BlueskyContracts1.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAtmosphereActivityRecommendationsQuery: Hashable, Sendable, Form.Coded {
        public var viewer: Coder::Coder.Text<W3C.DID>?
        public var limit: Int64?

        public init(viewer: Coder::Coder.Text<W3C.DID>? = nil, limit: Int64? = nil) {
            self.viewer = viewer
            self.limit = limit
        }
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAtmosphereAppsQuery: Hashable, Sendable, Form.Coded {
        public var category: String?

        public init(category: String? = nil) {
            self.category = category
        }
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAtmosphereExploreArticleRecommendationsQuery: Hashable, Sendable, Form.Coded {
        public var viewer: Coder::Coder.Text<W3C.DID>?
        public var limit: Int64?

        public init(viewer: Coder::Coder.Text<W3C.DID>? = nil, limit: Int64? = nil) {
            self.viewer = viewer
            self.limit = limit
        }
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAtmosphereExploreGalleryRecommendationsQuery: Hashable, Sendable, Form.Coded {
        public var viewer: Coder::Coder.Text<W3C.DID>?
        public var limit: Int64?

        public init(viewer: Coder::Coder.Text<W3C.DID>? = nil, limit: Int64? = nil) {
            self.viewer = viewer
            self.limit = limit
        }
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAtmosphereExplorePublicationRecommendationsQuery: Hashable, Sendable, Form.Coded {
        public var viewer: Coder::Coder.Text<W3C.DID>?
        public var limit: Int64?

        public init(viewer: Coder::Coder.Text<W3C.DID>? = nil, limit: Int64? = nil) {
            self.viewer = viewer
            self.limit = limit
        }
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAtmosphereExploreTabQuery: Hashable, Sendable, Form.Coded {
        public var langs: [Coder::Coder.Text<IETF.RFC.`5646`.Tag>]?

        public init(langs: [Coder::Coder.Text<IETF.RFC.`5646`.Tag>]? = nil) {
            self.langs = langs
        }
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAtmosphereRecommendationsQuery: Hashable, Sendable, Form.Coded {
        public var kind: String
        public var limit: Int64?
        public var langs: [Coder::Coder.Text<IETF.RFC.`5646`.Tag>]?

        public init(kind: String, limit: Int64? = nil, langs: [Coder::Coder.Text<IETF.RFC.`5646`.Tag>]? = nil) {
            self.kind = kind
            self.limit = limit
            self.langs = langs
        }
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAtmosphereRecommendedActivityQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var langs: [Coder::Coder.Text<IETF.RFC.`5646`.Tag>]?

        public init(limit: Int64? = nil, langs: [Coder::Coder.Text<IETF.RFC.`5646`.Tag>]? = nil) {
            self.limit = limit
            self.langs = langs
        }
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAtmosphereRecordViewQuery: Hashable, Sendable, Form.Coded {
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        public var cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>?

        public init(uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>, cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>? = nil) {
            self.uri = uri
            self.cid = cid
        }
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAtmosphereRecordViews: Hashable, Sendable, JSON.Coded {
        public var records: [Bluesky.AppBskyUnspeccedGetAtmosphereRecordViewsRecordRef]

        public init(records: [Bluesky.AppBskyUnspeccedGetAtmosphereRecordViewsRecordRef]) {
            self.records = records
        }
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAtmosphereTimelineV2Query: Hashable, Sendable, Form.Coded {
        public var cursor: String?

        public init(cursor: String? = nil) {
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetOnboardingSuggestedStarterPacksQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?

        public init(limit: Int64? = nil) {
            self.limit = limit
        }
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetOnboardingSuggestedStarterPacksSkeletonQuery: Hashable, Sendable, Form.Coded {
        public var viewer: Coder::Coder.Text<W3C.DID>?
        public var limit: Int64?

        public init(viewer: Coder::Coder.Text<W3C.DID>? = nil, limit: Int64? = nil) {
            self.viewer = viewer
            self.limit = limit
        }
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetOnboardingSuggestedUsersSkeletonQuery: Hashable, Sendable, Form.Coded {
        public var viewer: Coder::Coder.Text<W3C.DID>?
        public var category: String?
        public var limit: Int64?

        public init(viewer: Coder::Coder.Text<W3C.DID>? = nil, category: String? = nil, limit: Int64? = nil) {
            self.viewer = viewer
            self.category = category
            self.limit = limit
        }
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.Request {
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

extension BlueskyContracts1.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetPostThreadOtherV2Query: Hashable, Sendable, Form.Coded {
        public var anchor: Coder::Coder.Text<Bluesky.ATProtocol.URI>

        public init(anchor: Coder::Coder.Text<Bluesky.ATProtocol.URI>) {
            self.anchor = anchor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetPostThreadV2Query: Hashable, Sendable, Form.Coded {
        public var anchor: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        public var above: Bool?
        public var below: Int64?
        @Named("branchingFactor")
        public var branchingFactor: Int64?
        public var sort: String?

        public init(anchor: Coder::Coder.Text<Bluesky.ATProtocol.URI>, above: Bool? = nil, below: Int64? = nil, branchingFactor: Int64? = nil, sort: String? = nil) {
            self.anchor = anchor
            self.above = above
            self.below = below
            self.branchingFactor = branchingFactor
            self.sort = sort
        }
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetSuggestedFeedsQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?

        public init(limit: Int64? = nil) {
            self.limit = limit
        }
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetSuggestedFeedsSkeletonQuery: Hashable, Sendable, Form.Coded {
        public var viewer: Coder::Coder.Text<W3C.DID>?
        public var limit: Int64?

        public init(viewer: Coder::Coder.Text<W3C.DID>? = nil, limit: Int64? = nil) {
            self.viewer = viewer
            self.limit = limit
        }
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.Request {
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

extension BlueskyContracts1.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetSuggestedStarterPacksQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?

        public init(limit: Int64? = nil) {
            self.limit = limit
        }
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetSuggestedStarterPacksSkeletonQuery: Hashable, Sendable, Form.Coded {
        public var viewer: Coder::Coder.Text<W3C.DID>?
        public var limit: Int64?

        public init(viewer: Coder::Coder.Text<W3C.DID>? = nil, limit: Int64? = nil) {
            self.viewer = viewer
            self.limit = limit
        }
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.Request {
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

extension BlueskyContracts1.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetSuggestedUsersForDiscoverQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?

        public init(limit: Int64? = nil) {
            self.limit = limit
        }
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetSuggestedUsersForDiscoverSkeletonQuery: Hashable, Sendable, Form.Coded {
        public var viewer: Coder::Coder.Text<W3C.DID>?
        public var limit: Int64?

        public init(viewer: Coder::Coder.Text<W3C.DID>? = nil, limit: Int64? = nil) {
            self.viewer = viewer
            self.limit = limit
        }
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.Request {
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

extension BlueskyContracts1.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetSuggestedUsersForExploreSkeletonQuery: Hashable, Sendable, Form.Coded {
        public var viewer: Coder::Coder.Text<W3C.DID>?
        public var category: String?
        public var limit: Int64?

        public init(viewer: Coder::Coder.Text<W3C.DID>? = nil, category: String? = nil, limit: Int64? = nil) {
            self.viewer = viewer
            self.category = category
            self.limit = limit
        }
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.Request {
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

extension BlueskyContracts1.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetSuggestedUsersForSeeMoreSkeletonQuery: Hashable, Sendable, Form.Coded {
        public var viewer: Coder::Coder.Text<W3C.DID>?
        public var category: String?
        public var limit: Int64?

        public init(viewer: Coder::Coder.Text<W3C.DID>? = nil, category: String? = nil, limit: Int64? = nil) {
            self.viewer = viewer
            self.category = category
            self.limit = limit
        }
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetSuggestedUsersSkeletonQuery: Hashable, Sendable, Form.Coded {
        public var viewer: Coder::Coder.Text<W3C.DID>?
        public var category: String?
        public var limit: Int64?

        public init(viewer: Coder::Coder.Text<W3C.DID>? = nil, category: String? = nil, limit: Int64? = nil) {
            self.viewer = viewer
            self.category = category
            self.limit = limit
        }
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetSuggestionsSkeletonQuery: Hashable, Sendable, Form.Coded {
        public var viewer: Coder::Coder.Text<W3C.DID>?
        public var limit: Int64?
        public var cursor: String?
        @Named("relativeToDid")
        public var relativeToDid: Coder::Coder.Text<W3C.DID>?

        public init(viewer: Coder::Coder.Text<W3C.DID>? = nil, limit: Int64? = nil, cursor: String? = nil, relativeToDid: Coder::Coder.Text<W3C.DID>? = nil) {
            self.viewer = viewer
            self.limit = limit
            self.cursor = cursor
            self.relativeToDid = relativeToDid
        }
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetTrendingTopicsQuery: Hashable, Sendable, Form.Coded {
        public var viewer: Coder::Coder.Text<W3C.DID>?
        public var limit: Int64?

        public init(viewer: Coder::Coder.Text<W3C.DID>? = nil, limit: Int64? = nil) {
            self.viewer = viewer
            self.limit = limit
        }
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetTrendsQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?

        public init(limit: Int64? = nil) {
            self.limit = limit
        }
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetTrendsSkeletonQuery: Hashable, Sendable, Form.Coded {
        public var viewer: Coder::Coder.Text<W3C.DID>?
        public var limit: Int64?

        public init(viewer: Coder::Coder.Text<W3C.DID>? = nil, limit: Int64? = nil) {
            self.viewer = viewer
            self.limit = limit
        }
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.Request {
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

extension BlueskyContracts1.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SearchActorsSkeletonQuery: Hashable, Sendable, Form.Coded {
        public var q: String
        public var viewer: Coder::Coder.Text<W3C.DID>?
        public var typeahead: Bool?
        public var limit: Int64?
        public var cursor: String?

        public init(q: String, viewer: Coder::Coder.Text<W3C.DID>? = nil, typeahead: Bool? = nil, limit: Int64? = nil, cursor: String? = nil) {
            self.q = q
            self.viewer = viewer
            self.typeahead = typeahead
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SearchPostsSkeletonQuery: Hashable, Sendable, Form.Coded {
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
        public var viewer: Coder::Coder.Text<W3C.DID>?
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
            viewer: Coder::Coder.Text<W3C.DID>? = nil,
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

extension BlueskyContracts1.App.Bsky.Unspecced.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SearchStarterPacksSkeletonQuery: Hashable, Sendable, Form.Coded {
        public var q: String
        public var viewer: Coder::Coder.Text<W3C.DID>?
        public var limit: Int64?
        public var cursor: String?

        public init(q: String, viewer: Coder::Coder.Text<W3C.DID>? = nil, limit: Int64? = nil, cursor: String? = nil) {
            self.q = q
            self.viewer = viewer
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced {
    public enum Reply {}
}

extension BlueskyContracts1.App.Bsky.Unspecced.Reply {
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

extension BlueskyContracts1.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAtmosphereApps: Hashable, Sendable, JSON.Coded {
        public var apps: [Bluesky.AppBskyUnspeccedGetAtmosphereAppsAppCard]

        public init(apps: [Bluesky.AppBskyUnspeccedGetAtmosphereAppsAppCard]) {
            self.apps = apps
        }
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.Reply {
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

extension BlueskyContracts1.App.Bsky.Unspecced.Reply {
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

extension BlueskyContracts1.App.Bsky.Unspecced.Reply {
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

extension BlueskyContracts1.App.Bsky.Unspecced.Reply {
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

extension BlueskyContracts1.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAtmosphereRecommendations: Hashable, Sendable, JSON.Coded {
        public var items: [Bluesky.AppBskyUnspeccedGetAtmosphereRecommendationsItem]
        @Named("recIdStr")
        public var recIdStr: String
        @Named("feedUri")
        public var feedUri: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        @Named("feedDid")
        public var feedDid: Coder::Coder.Text<W3C.DID>

        public init(items: [Bluesky.AppBskyUnspeccedGetAtmosphereRecommendationsItem], recIdStr: String, feedUri: Coder::Coder.Text<Bluesky.ATProtocol.URI>, feedDid: Coder::Coder.Text<W3C.DID>) {
            self.items = items
            self.recIdStr = recIdStr
            self.feedUri = feedUri
            self.feedDid = feedDid
        }
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAtmosphereRecommendedActivity: Hashable, Sendable, JSON.Coded {
        public var items: [Bluesky.AppBskyUnspeccedGetAtmosphereRecommendedActivityItem]
        @Named("recIdStr")
        public var recIdStr: String
        @Named("feedUri")
        public var feedUri: Coder::Coder.Text<Bluesky.ATProtocol.URI>?
        @Named("feedDid")
        public var feedDid: Coder::Coder.Text<W3C.DID>?

        public init(
            items: [Bluesky.AppBskyUnspeccedGetAtmosphereRecommendedActivityItem],
            recIdStr: String,
            feedUri: Coder::Coder.Text<Bluesky.ATProtocol.URI>? = nil,
            feedDid: Coder::Coder.Text<W3C.DID>? = nil
        ) {
            self.items = items
            self.recIdStr = recIdStr
            self.feedUri = feedUri
            self.feedDid = feedDid
        }
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAtmosphereRecordView: Hashable, Sendable, JSON.Coded {
        public var view: BlueskyContracts1.App.Bsky.Unspecced.Reply.GetAtmosphereRecordView.View?
        @Named("associatedRefs")
        public var associatedRefs: [Bluesky.ComAtprotoRepoStrongRef]?
        @Named("associatedRecords")
        public var associatedRecords: [JSON]?

        public init(view: BlueskyContracts1.App.Bsky.Unspecced.Reply.GetAtmosphereRecordView.View? = nil, associatedRefs: [Bluesky.ComAtprotoRepoStrongRef]? = nil, associatedRecords: [JSON]? = nil) {
            self.view = view
            self.associatedRefs = associatedRefs
            self.associatedRecords = associatedRecords
        }
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAtmosphereRecordViews: Hashable, Sendable, JSON.Coded {
        public var views: [Bluesky.AppBskyUnspeccedGetAtmosphereRecordViewsRecordView]

        public init(views: [Bluesky.AppBskyUnspeccedGetAtmosphereRecordViewsRecordView]) {
            self.views = views
        }
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAtmosphereTimelineV2: Hashable, Sendable, JSON.Coded {
        public var feed: [BlueskyContracts1.App.Bsky.Unspecced.Reply.GetAtmosphereTimelineV2.Feed]
        @Named("relatedViews")
        public var relatedViews: [Bluesky.AppBskyActorDefsProfileViewBasicMember]
        public var cursor: String?

        public init(feed: [BlueskyContracts1.App.Bsky.Unspecced.Reply.GetAtmosphereTimelineV2.Feed], relatedViews: [Bluesky.AppBskyActorDefsProfileViewBasicMember], cursor: String? = nil) {
            self.feed = feed
            self.relatedViews = relatedViews
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.Reply {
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

extension BlueskyContracts1.App.Bsky.Unspecced.Reply {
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

extension BlueskyContracts1.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetOnboardingSuggestedStarterPacksSkeleton: Hashable, Sendable, JSON.Coded {
        @Named("starterPacks")
        public var starterPacks: [Coder::Coder.Text<Bluesky.ATProtocol.URI>]
        @Named("recIdStr")
        public var recIdStr: String?

        public init(starterPacks: [Coder::Coder.Text<Bluesky.ATProtocol.URI>], recIdStr: String? = nil) {
            self.starterPacks = starterPacks
            self.recIdStr = recIdStr
        }
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetOnboardingSuggestedUsersSkeleton: Hashable, Sendable, JSON.Coded {
        public var dids: [Coder::Coder.Text<W3C.DID>]
        @Named("recId")
        public var recId: String?
        @Named("recIdStr")
        public var recIdStr: String?

        public init(dids: [Coder::Coder.Text<W3C.DID>], recId: String? = nil, recIdStr: String? = nil) {
            self.dids = dids
            self.recId = recId
            self.recIdStr = recIdStr
        }
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.Reply {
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

extension BlueskyContracts1.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPostThreadOtherV2: Hashable, Sendable, JSON.Coded {
        public var thread: [Bluesky.AppBskyUnspeccedGetPostThreadOtherV2ThreadItem]

        public init(thread: [Bluesky.AppBskyUnspeccedGetPostThreadOtherV2ThreadItem]) {
            self.thread = thread
        }
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.Reply {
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

extension BlueskyContracts1.App.Bsky.Unspecced.Reply {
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

extension BlueskyContracts1.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSuggestedFeedsSkeleton: Hashable, Sendable, JSON.Coded {
        public var feeds: [Coder::Coder.Text<Bluesky.ATProtocol.URI>]
        @Named("recIdStr")
        public var recIdStr: String?

        public init(feeds: [Coder::Coder.Text<Bluesky.ATProtocol.URI>], recIdStr: String? = nil) {
            self.feeds = feeds
            self.recIdStr = recIdStr
        }
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.Reply {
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

extension BlueskyContracts1.App.Bsky.Unspecced.Reply {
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

extension BlueskyContracts1.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSuggestedStarterPacksSkeleton: Hashable, Sendable, JSON.Coded {
        @Named("starterPacks")
        public var starterPacks: [Coder::Coder.Text<Bluesky.ATProtocol.URI>]
        @Named("recIdStr")
        public var recIdStr: String?

        public init(starterPacks: [Coder::Coder.Text<Bluesky.ATProtocol.URI>], recIdStr: String? = nil) {
            self.starterPacks = starterPacks
            self.recIdStr = recIdStr
        }
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.Reply {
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

extension BlueskyContracts1.App.Bsky.Unspecced.Reply {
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

extension BlueskyContracts1.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSuggestedUsersForDiscoverSkeleton: Hashable, Sendable, JSON.Coded {
        public var dids: [Coder::Coder.Text<W3C.DID>]
        @Named("recIdStr")
        public var recIdStr: String?

        public init(dids: [Coder::Coder.Text<W3C.DID>], recIdStr: String? = nil) {
            self.dids = dids
            self.recIdStr = recIdStr
        }
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.Reply {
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

extension BlueskyContracts1.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSuggestedUsersForExploreSkeleton: Hashable, Sendable, JSON.Coded {
        public var dids: [Coder::Coder.Text<W3C.DID>]
        @Named("recIdStr")
        public var recIdStr: String?

        public init(dids: [Coder::Coder.Text<W3C.DID>], recIdStr: String? = nil) {
            self.dids = dids
            self.recIdStr = recIdStr
        }
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.Reply {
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

extension BlueskyContracts1.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSuggestedUsersForSeeMoreSkeleton: Hashable, Sendable, JSON.Coded {
        public var dids: [Coder::Coder.Text<W3C.DID>]
        @Named("recIdStr")
        public var recIdStr: String?

        public init(dids: [Coder::Coder.Text<W3C.DID>], recIdStr: String? = nil) {
            self.dids = dids
            self.recIdStr = recIdStr
        }
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSuggestedUsersSkeleton: Hashable, Sendable, JSON.Coded {
        public var dids: [Coder::Coder.Text<W3C.DID>]
        @Named("recId")
        public var recId: String?
        @Named("recIdStr")
        public var recIdStr: String?

        public init(dids: [Coder::Coder.Text<W3C.DID>], recId: String? = nil, recIdStr: String? = nil) {
            self.dids = dids
            self.recId = recId
            self.recIdStr = recIdStr
        }
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSuggestionsSkeleton: Hashable, Sendable, JSON.Coded {
        public var actors: [Bluesky.AppBskyUnspeccedDefsSkeletonSearchActor]
        public var cursor: String?
        @Named("relativeToDid")
        public var relativeToDid: Coder::Coder.Text<W3C.DID>?
        @Named("recId")
        public var recId: Int64?
        @Named("recIdStr")
        public var recIdStr: String?

        public init(actors: [Bluesky.AppBskyUnspeccedDefsSkeletonSearchActor], cursor: String? = nil, relativeToDid: Coder::Coder.Text<W3C.DID>? = nil, recId: Int64? = nil, recIdStr: String? = nil) {
            self.actors = actors
            self.cursor = cursor
            self.relativeToDid = relativeToDid
            self.recId = recId
            self.recIdStr = recIdStr
        }
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTaggedSuggestions: Hashable, Sendable, JSON.Coded {
        public var suggestions: [Bluesky.AppBskyUnspeccedGetTaggedSuggestionsSuggestion]

        public init(suggestions: [Bluesky.AppBskyUnspeccedGetTaggedSuggestionsSuggestion]) {
            self.suggestions = suggestions
        }
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.Reply {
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

extension BlueskyContracts1.App.Bsky.Unspecced.Reply {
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

extension BlueskyContracts1.App.Bsky.Unspecced.Reply {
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

extension BlueskyContracts1.App.Bsky.Unspecced.Reply {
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

extension BlueskyContracts1.App.Bsky.Unspecced.Reply {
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

extension BlueskyContracts1.App.Bsky.Unspecced.Reply {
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

extension BlueskyContracts1.App.Bsky.Unspecced.Reply.GetAtmosphereRecordView.View {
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

extension BlueskyContracts1.App.Bsky.Unspecced.Reply.GetAtmosphereRecordView {
    public enum View: Hashable, Sendable, JSON.Coded {
        indirect case appBskyEmbedExternalViewArticleMember(Bluesky.AppBskyEmbedExternalViewArticleMember)
        indirect case appBskyEmbedExternalViewArticlePublicationMember(Bluesky.AppBskyEmbedExternalViewArticlePublicationMember)
        indirect case appBskyEmbedExternalViewGalleryMember(Bluesky.AppBskyEmbedExternalViewGalleryMember)
        indirect case appBskyEmbedExternalViewLivestreamMember(Bluesky.AppBskyEmbedExternalViewLivestreamMember)
        case other(JSON)
    }
}

extension BlueskyContracts1.App.Bsky.Unspecced.Reply.GetAtmosphereTimelineV2.Feed {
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

extension BlueskyContracts1.App.Bsky.Unspecced.Reply.GetAtmosphereTimelineV2 {
    public enum Feed: Hashable, Sendable, JSON.Coded {
        indirect case appBskyUnspeccedGetAtmosphereTimelineV2ActivityItem(Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivityItem)
        indirect case appBskyUnspeccedGetAtmosphereTimelineV2ActivityActorGroup(Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivityActorGroup)
        indirect case appBskyUnspeccedGetAtmosphereTimelineV2ActivitySubjectGroup(Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivitySubjectGroup)
        case other(JSON)
    }
}
