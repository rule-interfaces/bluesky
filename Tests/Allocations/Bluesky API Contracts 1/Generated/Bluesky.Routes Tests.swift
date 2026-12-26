#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Bluesky_API_Contracts_1
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("BlueskyContracts1.App.Bsky.Actor.GetPreferences.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Actor.GetPreferences.route) }
            Self.record("BlueskyContracts1.App.Bsky.Actor.GetProfile.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Actor.GetProfile.route) }
            Self.record("BlueskyContracts1.App.Bsky.Actor.GetProfiles.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Actor.GetProfiles.route) }
            Self.record("BlueskyContracts1.App.Bsky.Actor.GetSuggestions.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Actor.GetSuggestions.route) }
            Self.record("BlueskyContracts1.App.Bsky.Actor.PutPreferences.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Actor.PutPreferences.route) }
            Self.record("BlueskyContracts1.App.Bsky.Actor.SearchActors.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Actor.SearchActors.route) }
            Self.record("BlueskyContracts1.App.Bsky.Actor.SearchActorsTypeahead.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Actor.SearchActorsTypeahead.route) }
            Self.record("BlueskyContracts1.App.Bsky.Ageassurance.Begin.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Ageassurance.Begin.route) }
            Self.record("BlueskyContracts1.App.Bsky.Ageassurance.GetConfig.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Ageassurance.GetConfig.route) }
            Self.record("BlueskyContracts1.App.Bsky.Ageassurance.GetState.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Ageassurance.GetState.route) }
            Self.record("BlueskyContracts1.App.Bsky.Bookmark.CreateBookmark.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Bookmark.CreateBookmark.route) }
            Self.record("BlueskyContracts1.App.Bsky.Bookmark.DeleteBookmark.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Bookmark.DeleteBookmark.route) }
            Self.record("BlueskyContracts1.App.Bsky.Bookmark.GetBookmarks.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Bookmark.GetBookmarks.route) }
            Self.record("BlueskyContracts1.App.Bsky.Contact.DismissMatch.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Contact.DismissMatch.route) }
            Self.record("BlueskyContracts1.App.Bsky.Contact.GetMatches.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Contact.GetMatches.route) }
            Self.record("BlueskyContracts1.App.Bsky.Contact.GetSyncStatus.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Contact.GetSyncStatus.route) }
            Self.record("BlueskyContracts1.App.Bsky.Contact.ImportContacts.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Contact.ImportContacts.route) }
            Self.record("BlueskyContracts1.App.Bsky.Contact.RemoveData.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Contact.RemoveData.route) }
            Self.record("BlueskyContracts1.App.Bsky.Contact.SendNotification.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Contact.SendNotification.route) }
            Self.record("BlueskyContracts1.App.Bsky.Contact.StartPhoneVerification.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Contact.StartPhoneVerification.route) }
            Self.record("BlueskyContracts1.App.Bsky.Contact.VerifyPhone.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Contact.VerifyPhone.route) }
            Self.record("BlueskyContracts1.App.Bsky.Draft.CreateDraft.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Draft.CreateDraft.route) }
            Self.record("BlueskyContracts1.App.Bsky.Draft.DeleteDraft.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Draft.DeleteDraft.route) }
            Self.record("BlueskyContracts1.App.Bsky.Draft.GetDrafts.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Draft.GetDrafts.route) }
            Self.record("BlueskyContracts1.App.Bsky.Draft.UpdateDraft.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Draft.UpdateDraft.route) }
            Self.record("BlueskyContracts1.App.Bsky.EmbedValue.GetEmbedExternalView.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.EmbedValue.GetEmbedExternalView.route) }
            Self.record("BlueskyContracts1.App.Bsky.Feed.DescribeFeedGenerator.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Feed.DescribeFeedGenerator.route) }
            Self.record("BlueskyContracts1.App.Bsky.Feed.GetActorFeeds.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Feed.GetActorFeeds.route) }
            Self.record("BlueskyContracts1.App.Bsky.Feed.GetActorLikes.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Feed.GetActorLikes.route) }
            Self.record("BlueskyContracts1.App.Bsky.Feed.GetAuthorFeed.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Feed.GetAuthorFeed.route) }
            Self.record("BlueskyContracts1.App.Bsky.Feed.GetFeed.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Feed.GetFeed.route) }
            Self.record("BlueskyContracts1.App.Bsky.Feed.GetFeedGenerator.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Feed.GetFeedGenerator.route) }
            Self.record("BlueskyContracts1.App.Bsky.Feed.GetFeedGenerators.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Feed.GetFeedGenerators.route) }
            Self.record("BlueskyContracts1.App.Bsky.Feed.GetFeedSkeleton.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Feed.GetFeedSkeleton.route) }
            Self.record("BlueskyContracts1.App.Bsky.Feed.GetLikes.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Feed.GetLikes.route) }
            Self.record("BlueskyContracts1.App.Bsky.Feed.GetListFeed.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Feed.GetListFeed.route) }
            Self.record("BlueskyContracts1.App.Bsky.Feed.GetPostThread.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Feed.GetPostThread.route) }
            Self.record("BlueskyContracts1.App.Bsky.Feed.GetPostVersions.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Feed.GetPostVersions.route) }
            Self.record("BlueskyContracts1.App.Bsky.Feed.GetPosts.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Feed.GetPosts.route) }
            Self.record("BlueskyContracts1.App.Bsky.Feed.GetQuotes.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Feed.GetQuotes.route) }
            Self.record("BlueskyContracts1.App.Bsky.Feed.GetRepostedBy.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Feed.GetRepostedBy.route) }
            Self.record("BlueskyContracts1.App.Bsky.Feed.GetSuggestedFeeds.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Feed.GetSuggestedFeeds.route) }
            Self.record("BlueskyContracts1.App.Bsky.Feed.GetTimeline.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Feed.GetTimeline.route) }
            Self.record("BlueskyContracts1.App.Bsky.Feed.SearchPosts.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Feed.SearchPosts.route) }
            Self.record("BlueskyContracts1.App.Bsky.Feed.SearchPostsV2.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Feed.SearchPostsV2.route) }
            Self.record("BlueskyContracts1.App.Bsky.Feed.SearchTopics.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Feed.SearchTopics.route) }
            Self.record("BlueskyContracts1.App.Bsky.Feed.SendInteractions.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Feed.SendInteractions.route) }
            Self.record("BlueskyContracts1.App.Bsky.Graph.GetActorStarterPacks.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Graph.GetActorStarterPacks.route) }
            Self.record("BlueskyContracts1.App.Bsky.Graph.GetBlocks.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Graph.GetBlocks.route) }
            Self.record("BlueskyContracts1.App.Bsky.Graph.GetFollowers.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Graph.GetFollowers.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("BlueskyContracts1.App.Bsky.Graph.GetFollows.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Graph.GetFollows.route) }
            Self.record("BlueskyContracts1.App.Bsky.Graph.GetKnownFollowers.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Graph.GetKnownFollowers.route) }
            Self.record("BlueskyContracts1.App.Bsky.Graph.GetList.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Graph.GetList.route) }
            Self.record("BlueskyContracts1.App.Bsky.Graph.GetListBlocks.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Graph.GetListBlocks.route) }
            Self.record("BlueskyContracts1.App.Bsky.Graph.GetListMutes.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Graph.GetListMutes.route) }
            Self.record("BlueskyContracts1.App.Bsky.Graph.GetLists.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Graph.GetLists.route) }
            Self.record("BlueskyContracts1.App.Bsky.Graph.GetListsWithMembership.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Graph.GetListsWithMembership.route) }
            Self.record("BlueskyContracts1.App.Bsky.Graph.GetMutes.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Graph.GetMutes.route) }
            Self.record("BlueskyContracts1.App.Bsky.Graph.GetRelationships.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Graph.GetRelationships.route) }
            Self.record("BlueskyContracts1.App.Bsky.Graph.GetStarterPack.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Graph.GetStarterPack.route) }
            Self.record("BlueskyContracts1.App.Bsky.Graph.GetStarterPacks.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Graph.GetStarterPacks.route) }
            Self.record("BlueskyContracts1.App.Bsky.Graph.GetStarterPacksWithMembership.route", expected: 3) {
                Benchmark.consume(BlueskyContracts1.App.Bsky.Graph.GetStarterPacksWithMembership.route)
            }
            Self.record("BlueskyContracts1.App.Bsky.Graph.GetSuggestedFollowsByActor.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Graph.GetSuggestedFollowsByActor.route) }
            Self.record("BlueskyContracts1.App.Bsky.Graph.MuteActor.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Graph.MuteActor.route) }
            Self.record("BlueskyContracts1.App.Bsky.Graph.MuteActorList.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Graph.MuteActorList.route) }
            Self.record("BlueskyContracts1.App.Bsky.Graph.MuteThread.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Graph.MuteThread.route) }
            Self.record("BlueskyContracts1.App.Bsky.Graph.SearchStarterPacks.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Graph.SearchStarterPacks.route) }
            Self.record("BlueskyContracts1.App.Bsky.Graph.SearchStarterPacksV2.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Graph.SearchStarterPacksV2.route) }
            Self.record("BlueskyContracts1.App.Bsky.Graph.UnmuteActor.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Graph.UnmuteActor.route) }
            Self.record("BlueskyContracts1.App.Bsky.Graph.UnmuteActorList.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Graph.UnmuteActorList.route) }
            Self.record("BlueskyContracts1.App.Bsky.Graph.UnmuteThread.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Graph.UnmuteThread.route) }
            Self.record("BlueskyContracts1.App.Bsky.Labeler.GetServices.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Labeler.GetServices.route) }
            Self.record("BlueskyContracts1.App.Bsky.Notification.GetGroupedNotifications.route", expected: 3) {
                Benchmark.consume(BlueskyContracts1.App.Bsky.Notification.GetGroupedNotifications.route)
            }
            Self.record("BlueskyContracts1.App.Bsky.Notification.GetPreferences.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Notification.GetPreferences.route) }
            Self.record("BlueskyContracts1.App.Bsky.Notification.GetUnreadCount.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Notification.GetUnreadCount.route) }
            Self.record("BlueskyContracts1.App.Bsky.Notification.ListActivitySubscriptions.route", expected: 3) {
                Benchmark.consume(BlueskyContracts1.App.Bsky.Notification.ListActivitySubscriptions.route)
            }
            Self.record("BlueskyContracts1.App.Bsky.Notification.ListNotifications.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Notification.ListNotifications.route) }
            Self.record("BlueskyContracts1.App.Bsky.Notification.PutActivitySubscription.route", expected: 3) {
                Benchmark.consume(BlueskyContracts1.App.Bsky.Notification.PutActivitySubscription.route)
            }
            Self.record("BlueskyContracts1.App.Bsky.Notification.PutPreferences.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Notification.PutPreferences.route) }
            Self.record("BlueskyContracts1.App.Bsky.Notification.PutPreferencesV2.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Notification.PutPreferencesV2.route) }
            Self.record("BlueskyContracts1.App.Bsky.Notification.RegisterPush.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Notification.RegisterPush.route) }
            Self.record("BlueskyContracts1.App.Bsky.Notification.UnregisterPush.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Notification.UnregisterPush.route) }
            Self.record("BlueskyContracts1.App.Bsky.Notification.UpdateSeen.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Notification.UpdateSeen.route) }
            Self.record("BlueskyContracts1.App.Bsky.Unspecced.GetAgeAssuranceState.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Unspecced.GetAgeAssuranceState.route) }
            Self.record("BlueskyContracts1.App.Bsky.Unspecced.GetAtmosphereActivityRecommendations.route", expected: 3) {
                Benchmark.consume(BlueskyContracts1.App.Bsky.Unspecced.GetAtmosphereActivityRecommendations.route)
            }
            Self.record("BlueskyContracts1.App.Bsky.Unspecced.GetAtmosphereApps.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Unspecced.GetAtmosphereApps.route) }
            Self.record("BlueskyContracts1.App.Bsky.Unspecced.GetAtmosphereExploreArticleRecommendations.route", expected: 3) {
                Benchmark.consume(BlueskyContracts1.App.Bsky.Unspecced.GetAtmosphereExploreArticleRecommendations.route)
            }
            Self.record("BlueskyContracts1.App.Bsky.Unspecced.GetAtmosphereExploreGalleryRecommendations.route", expected: 3) {
                Benchmark.consume(BlueskyContracts1.App.Bsky.Unspecced.GetAtmosphereExploreGalleryRecommendations.route)
            }
            Self.record("BlueskyContracts1.App.Bsky.Unspecced.GetAtmosphereExplorePublicationRecommendations.route", expected: 3) {
                Benchmark.consume(BlueskyContracts1.App.Bsky.Unspecced.GetAtmosphereExplorePublicationRecommendations.route)
            }
            Self.record("BlueskyContracts1.App.Bsky.Unspecced.GetAtmosphereExploreTab.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Unspecced.GetAtmosphereExploreTab.route) }
            Self.record("BlueskyContracts1.App.Bsky.Unspecced.GetAtmosphereRecommendations.route", expected: 3) {
                Benchmark.consume(BlueskyContracts1.App.Bsky.Unspecced.GetAtmosphereRecommendations.route)
            }
            Self.record("BlueskyContracts1.App.Bsky.Unspecced.GetAtmosphereRecommendedActivity.route", expected: 3) {
                Benchmark.consume(BlueskyContracts1.App.Bsky.Unspecced.GetAtmosphereRecommendedActivity.route)
            }
            Self.record("BlueskyContracts1.App.Bsky.Unspecced.GetAtmosphereRecordView.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Unspecced.GetAtmosphereRecordView.route) }
            Self.record("BlueskyContracts1.App.Bsky.Unspecced.GetAtmosphereRecordViews.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Unspecced.GetAtmosphereRecordViews.route) }
            Self.record("BlueskyContracts1.App.Bsky.Unspecced.GetAtmosphereTimelineV2.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Unspecced.GetAtmosphereTimelineV2.route) }
            Self.record("BlueskyContracts1.App.Bsky.Unspecced.GetConfig.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Unspecced.GetConfig.route) }
            Self.record("BlueskyContracts1.App.Bsky.Unspecced.GetOnboardingSuggestedStarterPacks.route", expected: 3) {
                Benchmark.consume(BlueskyContracts1.App.Bsky.Unspecced.GetOnboardingSuggestedStarterPacks.route)
            }
            Self.record("BlueskyContracts1.App.Bsky.Unspecced.GetOnboardingSuggestedStarterPacksSkeleton.route", expected: 3) {
                Benchmark.consume(BlueskyContracts1.App.Bsky.Unspecced.GetOnboardingSuggestedStarterPacksSkeleton.route)
            }
            Self.record("BlueskyContracts1.App.Bsky.Unspecced.GetOnboardingSuggestedUsersSkeleton.route", expected: 3) {
                Benchmark.consume(BlueskyContracts1.App.Bsky.Unspecced.GetOnboardingSuggestedUsersSkeleton.route)
            }
            Self.record("BlueskyContracts1.App.Bsky.Unspecced.GetPopularFeedGenerators.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Unspecced.GetPopularFeedGenerators.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("BlueskyContracts1.App.Bsky.Unspecced.GetPostThreadOtherV2.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Unspecced.GetPostThreadOtherV2.route) }
            Self.record("BlueskyContracts1.App.Bsky.Unspecced.GetPostThreadV2.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Unspecced.GetPostThreadV2.route) }
            Self.record("BlueskyContracts1.App.Bsky.Unspecced.GetSuggestedFeeds.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Unspecced.GetSuggestedFeeds.route) }
            Self.record("BlueskyContracts1.App.Bsky.Unspecced.GetSuggestedFeedsSkeleton.route", expected: 3) {
                Benchmark.consume(BlueskyContracts1.App.Bsky.Unspecced.GetSuggestedFeedsSkeleton.route)
            }
            Self.record("BlueskyContracts1.App.Bsky.Unspecced.GetSuggestedOnboardingUsers.route", expected: 3) {
                Benchmark.consume(BlueskyContracts1.App.Bsky.Unspecced.GetSuggestedOnboardingUsers.route)
            }
            Self.record("BlueskyContracts1.App.Bsky.Unspecced.GetSuggestedStarterPacks.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Unspecced.GetSuggestedStarterPacks.route) }
            Self.record("BlueskyContracts1.App.Bsky.Unspecced.GetSuggestedStarterPacksSkeleton.route", expected: 3) {
                Benchmark.consume(BlueskyContracts1.App.Bsky.Unspecced.GetSuggestedStarterPacksSkeleton.route)
            }
            Self.record("BlueskyContracts1.App.Bsky.Unspecced.GetSuggestedUsers.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Unspecced.GetSuggestedUsers.route) }
            Self.record("BlueskyContracts1.App.Bsky.Unspecced.GetSuggestedUsersForDiscover.route", expected: 3) {
                Benchmark.consume(BlueskyContracts1.App.Bsky.Unspecced.GetSuggestedUsersForDiscover.route)
            }
            Self.record("BlueskyContracts1.App.Bsky.Unspecced.GetSuggestedUsersForDiscoverSkeleton.route", expected: 3) {
                Benchmark.consume(BlueskyContracts1.App.Bsky.Unspecced.GetSuggestedUsersForDiscoverSkeleton.route)
            }
            Self.record("BlueskyContracts1.App.Bsky.Unspecced.GetSuggestedUsersForExplore.route", expected: 3) {
                Benchmark.consume(BlueskyContracts1.App.Bsky.Unspecced.GetSuggestedUsersForExplore.route)
            }
            Self.record("BlueskyContracts1.App.Bsky.Unspecced.GetSuggestedUsersForExploreSkeleton.route", expected: 3) {
                Benchmark.consume(BlueskyContracts1.App.Bsky.Unspecced.GetSuggestedUsersForExploreSkeleton.route)
            }
            Self.record("BlueskyContracts1.App.Bsky.Unspecced.GetSuggestedUsersForSeeMore.route", expected: 3) {
                Benchmark.consume(BlueskyContracts1.App.Bsky.Unspecced.GetSuggestedUsersForSeeMore.route)
            }
            Self.record("BlueskyContracts1.App.Bsky.Unspecced.GetSuggestedUsersForSeeMoreSkeleton.route", expected: 3) {
                Benchmark.consume(BlueskyContracts1.App.Bsky.Unspecced.GetSuggestedUsersForSeeMoreSkeleton.route)
            }
            Self.record("BlueskyContracts1.App.Bsky.Unspecced.GetSuggestedUsersSkeleton.route", expected: 3) {
                Benchmark.consume(BlueskyContracts1.App.Bsky.Unspecced.GetSuggestedUsersSkeleton.route)
            }
            Self.record("BlueskyContracts1.App.Bsky.Unspecced.GetSuggestionsSkeleton.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Unspecced.GetSuggestionsSkeleton.route) }
            Self.record("BlueskyContracts1.App.Bsky.Unspecced.GetTaggedSuggestions.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Unspecced.GetTaggedSuggestions.route) }
            Self.record("BlueskyContracts1.App.Bsky.Unspecced.GetTrendingTopics.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Unspecced.GetTrendingTopics.route) }
            Self.record("BlueskyContracts1.App.Bsky.Unspecced.GetTrends.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Unspecced.GetTrends.route) }
            Self.record("BlueskyContracts1.App.Bsky.Unspecced.GetTrendsSkeleton.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Unspecced.GetTrendsSkeleton.route) }
            Self.record("BlueskyContracts1.App.Bsky.Unspecced.InitAgeAssurance.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Unspecced.InitAgeAssurance.route) }
            Self.record("BlueskyContracts1.App.Bsky.Unspecced.SearchActorsSkeleton.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Unspecced.SearchActorsSkeleton.route) }
            Self.record("BlueskyContracts1.App.Bsky.Unspecced.SearchPostsSkeleton.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Unspecced.SearchPostsSkeleton.route) }
            Self.record("BlueskyContracts1.App.Bsky.Unspecced.SearchStarterPacksSkeleton.route", expected: 3) {
                Benchmark.consume(BlueskyContracts1.App.Bsky.Unspecced.SearchStarterPacksSkeleton.route)
            }
            Self.record("BlueskyContracts1.App.Bsky.Video.AbortUpload.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Video.AbortUpload.route) }
            Self.record("BlueskyContracts1.App.Bsky.Video.FinishUpload.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Video.FinishUpload.route) }
            Self.record("BlueskyContracts1.App.Bsky.Video.GetJobStatus.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Video.GetJobStatus.route) }
            Self.record("BlueskyContracts1.App.Bsky.Video.GetUploadLimits.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Video.GetUploadLimits.route) }
            Self.record("BlueskyContracts1.App.Bsky.Video.GetUploadStatus.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Video.GetUploadStatus.route) }
            Self.record("BlueskyContracts1.App.Bsky.Video.StartUpload.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Video.StartUpload.route) }
            Self.record("BlueskyContracts1.App.Bsky.Video.UploadPart.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Video.UploadPart.route) }
            Self.record("BlueskyContracts1.App.Bsky.Video.UploadVideo.route", expected: 3) { Benchmark.consume(BlueskyContracts1.App.Bsky.Video.UploadVideo.route) }
        }
    }
#endif
