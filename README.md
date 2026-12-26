# bluesky-api

Bluesky's API as one typed interface: each call is one value, printed as a request and read back.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/bluesky-api", branch: "main")`
- `.product(name: "Bluesky API", package: "bluesky-api")`
- `.product(name: "Bluesky API HTTP Client", package: "bluesky-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Bluesky API Test Support", package: "bluesky-api")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Lazy` here has the same name as the one of guillermomuntaner/Burritos; to use both, write:

`.product(name: "Burritos", package: "Burritos", moduleAliases: ["Lazy": "BurritosLazy"])`

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Bluesky API` (library)
- `Bluesky API HTTP Client` (library)
- `Bluesky API Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Bluesky_API

- `Bluesky.API` (typealias)
- `Bluesky.Path` (struct)
- `Bluesky.Path.App` (struct)
- `Bluesky.Path.App.Bsky` (struct)
- `Bluesky.Path.App.Bsky.Actor` (struct)
- `Bluesky.Path.App.Bsky.Ageassurance` (struct)
- `Bluesky.Path.App.Bsky.Bookmark` (struct)
- `Bluesky.Path.App.Bsky.Contact` (struct)
- `Bluesky.Path.App.Bsky.Draft` (struct)
- `Bluesky.Path.App.Bsky.Embed` (struct)
- `Bluesky.Path.App.Bsky.Feed` (struct)
- `Bluesky.Path.App.Bsky.Graph` (struct)
- `Bluesky.Path.App.Bsky.Labeler` (struct)
- `Bluesky.Path.App.Bsky.Notification` (struct)
- `Bluesky.Path.App.Bsky.Unspecced` (struct)
- `Bluesky.Path.App.Bsky.Video` (struct)
- `Bluesky.Path.Chat` (struct)
- `Bluesky.Path.Chat.Bsky` (struct)
- `Bluesky.Path.Chat.Bsky.Actor` (struct)
- `Bluesky.Path.Chat.Bsky.Convo` (struct)
- `Bluesky.Path.Chat.Bsky.Group` (struct)
- `Bluesky.Path.Chat.Bsky.Moderation` (struct)
- `Bluesky.Path.Chat.Bsky.Notification` (struct)
- `Bluesky.Path.Com` (struct)
- `Bluesky.Path.Com.Atproto` (struct)
- `Bluesky.Path.Com.Atproto.Admin` (struct)
- `Bluesky.Path.Com.Atproto.Identity` (struct)
- `Bluesky.Path.Com.Atproto.Label` (struct)
- `Bluesky.Path.Com.Atproto.Lexicon` (struct)
- `Bluesky.Path.Com.Atproto.Managedspace` (struct)
- `Bluesky.Path.Com.Atproto.Memberspace` (struct)
- `Bluesky.Path.Com.Atproto.Moderation` (struct)
- `Bluesky.Path.Com.Atproto.Repo` (struct)
- `Bluesky.Path.Com.Atproto.Server` (struct)
- `Bluesky.Path.Com.Atproto.Space` (struct)
- `Bluesky.Path.Com.Atproto.Sync` (struct)
- `Bluesky.Path.Com.Atproto.Temp` (struct)
- `Bluesky.Path.Tools` (struct)
- `Bluesky.Path.Tools.Ozone` (struct)
- `Bluesky.Path.Tools.Ozone.Communication` (struct)
- `Bluesky.Path.Tools.Ozone.Hosting` (struct)
- `Bluesky.Path.Tools.Ozone.Inbox` (struct)
- `Bluesky.Path.Tools.Ozone.Moderation` (struct)
- `Bluesky.Path.Tools.Ozone.Queue` (struct)
- `Bluesky.Path.Tools.Ozone.Report` (struct)
- `Bluesky.Path.Tools.Ozone.Safelink` (struct)
- `Bluesky.Path.Tools.Ozone.Server` (struct)
- `Bluesky.Path.Tools.Ozone.Set` (struct)
- `Bluesky.Path.Tools.Ozone.Setting` (struct)
- `Bluesky.Path.Tools.Ozone.Signature` (struct)
- `Bluesky.Path.Tools.Ozone.Team` (struct)
- `Bluesky.Path.Tools.Ozone.Verification` (struct)
- `BlueskyContracts` (enum)
- `BlueskyContracts.API` (struct)
- `BlueskyContracts.API.App` (typealias)
- `BlueskyContracts.API.Chat` (typealias)
- `BlueskyContracts.API.Com` (typealias)
- `BlueskyContracts.API.Interface` (protocol)
- `BlueskyContracts.API.Tools` (typealias)

## Operations

### `BlueskyContracts1.App.Bsky.Actor`

- `getPreferences()`: `GET /xrpc/app.bsky.actor.getPreferences`
- `getProfile(_:)`: `GET /xrpc/app.bsky.actor.getProfile`
- `getProfiles(_:)`: `GET /xrpc/app.bsky.actor.getProfiles`
- `getSuggestions(_:)`: `GET /xrpc/app.bsky.actor.getSuggestions`
- `putPreferences(_:)`: `POST /xrpc/app.bsky.actor.putPreferences`
- `searchActors(_:)`: `GET /xrpc/app.bsky.actor.searchActors`
- `searchActorsTypeahead(_:)`: `GET /xrpc/app.bsky.actor.searchActorsTypeahead`

### `BlueskyContracts1.App.Bsky.Ageassurance`

- `begin(_:)`: `POST /xrpc/app.bsky.ageassurance.begin`
- `getConfig()`: `GET /xrpc/app.bsky.ageassurance.getConfig`
- `getState(_:)`: `GET /xrpc/app.bsky.ageassurance.getState`

### `BlueskyContracts1.App.Bsky.Bookmark`

- `createBookmark(_:)`: `POST /xrpc/app.bsky.bookmark.createBookmark`
- `deleteBookmark(_:)`: `POST /xrpc/app.bsky.bookmark.deleteBookmark`
- `getBookmarks(_:)`: `GET /xrpc/app.bsky.bookmark.getBookmarks`

### `BlueskyContracts1.App.Bsky.Contact`

- `dismissMatch(_:)`: `POST /xrpc/app.bsky.contact.dismissMatch`
- `getMatches(_:)`: `GET /xrpc/app.bsky.contact.getMatches`
- `getSyncStatus()`: `GET /xrpc/app.bsky.contact.getSyncStatus`
- `importContacts(_:)`: `POST /xrpc/app.bsky.contact.importContacts`
- `removeData(_:)`: `POST /xrpc/app.bsky.contact.removeData`
- `sendNotification(_:)`: `POST /xrpc/app.bsky.contact.sendNotification`
- `startPhoneVerification(_:)`: `POST /xrpc/app.bsky.contact.startPhoneVerification`
- `verifyPhone(_:)`: `POST /xrpc/app.bsky.contact.verifyPhone`

### `BlueskyContracts1.App.Bsky.Draft`

- `createDraft(_:)`: `POST /xrpc/app.bsky.draft.createDraft`
- `deleteDraft(_:)`: `POST /xrpc/app.bsky.draft.deleteDraft`
- `getDrafts(_:)`: `GET /xrpc/app.bsky.draft.getDrafts`
- `updateDraft(_:)`: `POST /xrpc/app.bsky.draft.updateDraft`

### `BlueskyContracts1.App.Bsky.EmbedValue`

- `getEmbedExternalView(_:)`: `GET /xrpc/app.bsky.embed.getEmbedExternalView`

### `BlueskyContracts1.App.Bsky.Feed`

- `describeFeedGenerator()`: `GET /xrpc/app.bsky.feed.describeFeedGenerator`
- `getActorFeeds(_:)`: `GET /xrpc/app.bsky.feed.getActorFeeds`
- `getActorLikes(_:)`: `GET /xrpc/app.bsky.feed.getActorLikes`
- `getAuthorFeed(_:)`: `GET /xrpc/app.bsky.feed.getAuthorFeed`
- `getFeed(_:)`: `GET /xrpc/app.bsky.feed.getFeed`
- `getFeedGenerator(_:)`: `GET /xrpc/app.bsky.feed.getFeedGenerator`
- `getFeedGenerators(_:)`: `GET /xrpc/app.bsky.feed.getFeedGenerators`
- `getFeedSkeleton(_:)`: `GET /xrpc/app.bsky.feed.getFeedSkeleton`
- `getLikes(_:)`: `GET /xrpc/app.bsky.feed.getLikes`
- `getListFeed(_:)`: `GET /xrpc/app.bsky.feed.getListFeed`
- `getPostThread(_:)`: `GET /xrpc/app.bsky.feed.getPostThread`
- `getPostVersions(_:)`: `GET /xrpc/app.bsky.feed.getPostVersions`
- `getPosts(_:)`: `GET /xrpc/app.bsky.feed.getPosts`
- `getQuotes(_:)`: `GET /xrpc/app.bsky.feed.getQuotes`
- `getRepostedBy(_:)`: `GET /xrpc/app.bsky.feed.getRepostedBy`
- `getSuggestedFeeds(_:)`: `GET /xrpc/app.bsky.feed.getSuggestedFeeds`
- `getTimeline(_:)`: `GET /xrpc/app.bsky.feed.getTimeline`
- `searchPosts(_:)`: `GET /xrpc/app.bsky.feed.searchPosts`
- `searchPostsV2(_:)`: `GET /xrpc/app.bsky.feed.searchPostsV2`
- `searchTopics(_:)`: `GET /xrpc/app.bsky.feed.searchTopics`
- `sendInteractions(_:)`: `POST /xrpc/app.bsky.feed.sendInteractions`

### `BlueskyContracts1.App.Bsky.Graph`

- `getActorStarterPacks(_:)`: `GET /xrpc/app.bsky.graph.getActorStarterPacks`
- `getBlocks(_:)`: `GET /xrpc/app.bsky.graph.getBlocks`
- `getFollowers(_:)`: `GET /xrpc/app.bsky.graph.getFollowers`
- `getFollows(_:)`: `GET /xrpc/app.bsky.graph.getFollows`
- `getKnownFollowers(_:)`: `GET /xrpc/app.bsky.graph.getKnownFollowers`
- `getList(_:)`: `GET /xrpc/app.bsky.graph.getList`
- `getListBlocks(_:)`: `GET /xrpc/app.bsky.graph.getListBlocks`
- `getListMutes(_:)`: `GET /xrpc/app.bsky.graph.getListMutes`
- `getLists(_:)`: `GET /xrpc/app.bsky.graph.getLists`
- `getListsWithMembership(_:)`: `GET /xrpc/app.bsky.graph.getListsWithMembership`
- `getMutes(_:)`: `GET /xrpc/app.bsky.graph.getMutes`
- `getRelationships(_:)`: `GET /xrpc/app.bsky.graph.getRelationships`
- `getStarterPack(_:)`: `GET /xrpc/app.bsky.graph.getStarterPack`
- `getStarterPacks(_:)`: `GET /xrpc/app.bsky.graph.getStarterPacks`
- `getStarterPacksWithMembership(_:)`: `GET /xrpc/app.bsky.graph.getStarterPacksWithMembership`
- `getSuggestedFollowsByActor(_:)`: `GET /xrpc/app.bsky.graph.getSuggestedFollowsByActor`
- `muteActor(_:)`: `POST /xrpc/app.bsky.graph.muteActor`
- `muteActorList(_:)`: `POST /xrpc/app.bsky.graph.muteActorList`
- `muteThread(_:)`: `POST /xrpc/app.bsky.graph.muteThread`
- `searchStarterPacks(_:)`: `GET /xrpc/app.bsky.graph.searchStarterPacks`
- `searchStarterPacksV2(_:)`: `GET /xrpc/app.bsky.graph.searchStarterPacksV2`
- `unmuteActor(_:)`: `POST /xrpc/app.bsky.graph.unmuteActor`
- `unmuteActorList(_:)`: `POST /xrpc/app.bsky.graph.unmuteActorList`
- `unmuteThread(_:)`: `POST /xrpc/app.bsky.graph.unmuteThread`

### `BlueskyContracts1.App.Bsky.Labeler`

- `getServices(_:)`: `GET /xrpc/app.bsky.labeler.getServices`

### `BlueskyContracts1.App.Bsky.Notification`

- `getGroupedNotifications(_:)`: `GET /xrpc/app.bsky.notification.getGroupedNotifications`
- `getPreferences()`: `GET /xrpc/app.bsky.notification.getPreferences`
- `getUnreadCount(_:)`: `GET /xrpc/app.bsky.notification.getUnreadCount`
- `listActivitySubscriptions(_:)`: `GET /xrpc/app.bsky.notification.listActivitySubscriptions`
- `listNotifications(_:)`: `GET /xrpc/app.bsky.notification.listNotifications`
- `putActivitySubscription(_:)`: `POST /xrpc/app.bsky.notification.putActivitySubscription`
- `putPreferences(_:)`: `POST /xrpc/app.bsky.notification.putPreferences`
- `putPreferencesV2(_:)`: `POST /xrpc/app.bsky.notification.putPreferencesV2`
- `registerPush(_:)`: `POST /xrpc/app.bsky.notification.registerPush`
- `unregisterPush(_:)`: `POST /xrpc/app.bsky.notification.unregisterPush`
- `updateSeen(_:)`: `POST /xrpc/app.bsky.notification.updateSeen`

### `BlueskyContracts1.App.Bsky.Unspecced`

- `getAgeAssuranceState()`: `GET /xrpc/app.bsky.unspecced.getAgeAssuranceState`
- `getAtmosphereActivityRecommendations(_:)`: `GET /xrpc/app.bsky.unspecced.getAtmosphereActivityRecommendations`
- `getAtmosphereApps(_:)`: `GET /xrpc/app.bsky.unspecced.getAtmosphereApps`
- `getAtmosphereExploreArticleRecommendations(_:)`: `GET /xrpc/app.bsky.unspecced.getAtmosphereExploreArticleRecommendations`
- `getAtmosphereExploreGalleryRecommendations(_:)`: `GET /xrpc/app.bsky.unspecced.getAtmosphereExploreGalleryRecommendations`
- `getAtmosphereExplorePublicationRecommendations(_:)`: `GET /xrpc/app.bsky.unspecced.getAtmosphereExplorePublicationRecommendations`
- `getAtmosphereExploreTab(_:)`: `GET /xrpc/app.bsky.unspecced.getAtmosphereExploreTab`
- `getAtmosphereRecommendations(_:)`: `GET /xrpc/app.bsky.unspecced.getAtmosphereRecommendations`
- `getAtmosphereRecommendedActivity(_:)`: `GET /xrpc/app.bsky.unspecced.getAtmosphereRecommendedActivity`
- `getAtmosphereRecordView(_:)`: `GET /xrpc/app.bsky.unspecced.getAtmosphereRecordView`
- `getAtmosphereRecordViews(_:)`: `POST /xrpc/app.bsky.unspecced.getAtmosphereRecordViews`
- `getAtmosphereTimelineV2(_:)`: `GET /xrpc/app.bsky.unspecced.getAtmosphereTimelineV2`
- `getConfig()`: `GET /xrpc/app.bsky.unspecced.getConfig`
- `getOnboardingSuggestedStarterPacks(_:)`: `GET /xrpc/app.bsky.unspecced.getOnboardingSuggestedStarterPacks`
- `getOnboardingSuggestedStarterPacksSkeleton(_:)`: `GET /xrpc/app.bsky.unspecced.getOnboardingSuggestedStarterPacksSkeleton`
- `getOnboardingSuggestedUsersSkeleton(_:)`: `GET /xrpc/app.bsky.unspecced.getOnboardingSuggestedUsersSkeleton`
- `getPopularFeedGenerators(_:)`: `GET /xrpc/app.bsky.unspecced.getPopularFeedGenerators`
- `getPostThreadOtherV2(_:)`: `GET /xrpc/app.bsky.unspecced.getPostThreadOtherV2`
- `getPostThreadV2(_:)`: `GET /xrpc/app.bsky.unspecced.getPostThreadV2`
- `getSuggestedFeeds(_:)`: `GET /xrpc/app.bsky.unspecced.getSuggestedFeeds`
- `getSuggestedFeedsSkeleton(_:)`: `GET /xrpc/app.bsky.unspecced.getSuggestedFeedsSkeleton`
- `getSuggestedOnboardingUsers(_:)`: `GET /xrpc/app.bsky.unspecced.getSuggestedOnboardingUsers`
- `getSuggestedStarterPacks(_:)`: `GET /xrpc/app.bsky.unspecced.getSuggestedStarterPacks`
- `getSuggestedStarterPacksSkeleton(_:)`: `GET /xrpc/app.bsky.unspecced.getSuggestedStarterPacksSkeleton`
- `getSuggestedUsers(_:)`: `GET /xrpc/app.bsky.unspecced.getSuggestedUsers`
- `getSuggestedUsersForDiscover(_:)`: `GET /xrpc/app.bsky.unspecced.getSuggestedUsersForDiscover`
- `getSuggestedUsersForDiscoverSkeleton(_:)`: `GET /xrpc/app.bsky.unspecced.getSuggestedUsersForDiscoverSkeleton`
- `getSuggestedUsersForExplore(_:)`: `GET /xrpc/app.bsky.unspecced.getSuggestedUsersForExplore`
- `getSuggestedUsersForExploreSkeleton(_:)`: `GET /xrpc/app.bsky.unspecced.getSuggestedUsersForExploreSkeleton`
- `getSuggestedUsersForSeeMore(_:)`: `GET /xrpc/app.bsky.unspecced.getSuggestedUsersForSeeMore`
- `getSuggestedUsersForSeeMoreSkeleton(_:)`: `GET /xrpc/app.bsky.unspecced.getSuggestedUsersForSeeMoreSkeleton`
- `getSuggestedUsersSkeleton(_:)`: `GET /xrpc/app.bsky.unspecced.getSuggestedUsersSkeleton`
- `getSuggestionsSkeleton(_:)`: `GET /xrpc/app.bsky.unspecced.getSuggestionsSkeleton`
- `getTaggedSuggestions()`: `GET /xrpc/app.bsky.unspecced.getTaggedSuggestions`
- `getTrendingTopics(_:)`: `GET /xrpc/app.bsky.unspecced.getTrendingTopics`
- `getTrends(_:)`: `GET /xrpc/app.bsky.unspecced.getTrends`
- `getTrendsSkeleton(_:)`: `GET /xrpc/app.bsky.unspecced.getTrendsSkeleton`
- `initAgeAssurance(_:)`: `POST /xrpc/app.bsky.unspecced.initAgeAssurance`
- `searchActorsSkeleton(_:)`: `GET /xrpc/app.bsky.unspecced.searchActorsSkeleton`
- `searchPostsSkeleton(_:)`: `GET /xrpc/app.bsky.unspecced.searchPostsSkeleton`
- `searchStarterPacksSkeleton(_:)`: `GET /xrpc/app.bsky.unspecced.searchStarterPacksSkeleton`

### `BlueskyContracts1.App.Bsky.Video`

- `abortUpload(_:)`: `POST /xrpc/app.bsky.video.abortUpload`
- `finishUpload(_:)`: `POST /xrpc/app.bsky.video.finishUpload`
- `getJobStatus(_:)`: `GET /xrpc/app.bsky.video.getJobStatus`
- `getUploadLimits()`: `GET /xrpc/app.bsky.video.getUploadLimits`
- `getUploadStatus(_:)`: `GET /xrpc/app.bsky.video.getUploadStatus`
- `startUpload(_:)`: `POST /xrpc/app.bsky.video.startUpload`
- `uploadPart(_:_:)`: `POST /xrpc/app.bsky.video.uploadPart`
- `uploadVideo(_:_:)`: `POST /xrpc/app.bsky.video.uploadVideo`

### `BlueskyContracts2.Chat.Bsky.Actor`

- `deleteAccount()`: `POST /xrpc/chat.bsky.actor.deleteAccount`
- `exportAccountData()`: `GET /xrpc/chat.bsky.actor.exportAccountData`
- `getStatus()`: `GET /xrpc/chat.bsky.actor.getStatus`

### `BlueskyContracts2.Chat.Bsky.Convo`

- `acceptConvo(_:)`: `POST /xrpc/chat.bsky.convo.acceptConvo`
- `addReaction(_:)`: `POST /xrpc/chat.bsky.convo.addReaction`
- `deleteMessageForSelf(_:)`: `POST /xrpc/chat.bsky.convo.deleteMessageForSelf`
- `getConvo(_:)`: `GET /xrpc/chat.bsky.convo.getConvo`
- `getConvoAvailability(_:)`: `GET /xrpc/chat.bsky.convo.getConvoAvailability`
- `getConvoForMembers(_:)`: `GET /xrpc/chat.bsky.convo.getConvoForMembers`
- `getConvoMembers(_:)`: `GET /xrpc/chat.bsky.convo.getConvoMembers`
- `getLog(_:)`: `GET /xrpc/chat.bsky.convo.getLog`
- `getMessages(_:)`: `GET /xrpc/chat.bsky.convo.getMessages`
- `getUnreadCounts(_:)`: `GET /xrpc/chat.bsky.convo.getUnreadCounts`
- `leaveConvo(_:)`: `POST /xrpc/chat.bsky.convo.leaveConvo`
- `listConvoRequests(_:)`: `GET /xrpc/chat.bsky.convo.listConvoRequests`
- `listConvos(_:)`: `GET /xrpc/chat.bsky.convo.listConvos`
- `lockConvo(_:)`: `POST /xrpc/chat.bsky.convo.lockConvo`
- `muteConvo(_:)`: `POST /xrpc/chat.bsky.convo.muteConvo`
- `removeReaction(_:)`: `POST /xrpc/chat.bsky.convo.removeReaction`
- `sendMessage(_:)`: `POST /xrpc/chat.bsky.convo.sendMessage`
- `sendMessageBatch(_:)`: `POST /xrpc/chat.bsky.convo.sendMessageBatch`
- `unlockConvo(_:)`: `POST /xrpc/chat.bsky.convo.unlockConvo`
- `unmuteConvo(_:)`: `POST /xrpc/chat.bsky.convo.unmuteConvo`
- `updateAllRead(_:)`: `POST /xrpc/chat.bsky.convo.updateAllRead`
- `updateRead(_:)`: `POST /xrpc/chat.bsky.convo.updateRead`

### `BlueskyContracts2.Chat.Bsky.Group`

- `addMembers(_:)`: `POST /xrpc/chat.bsky.group.addMembers`
- `approveJoinRequest(_:)`: `POST /xrpc/chat.bsky.group.approveJoinRequest`
- `createGroup(_:)`: `POST /xrpc/chat.bsky.group.createGroup`
- `createJoinLink(_:)`: `POST /xrpc/chat.bsky.group.createJoinLink`
- `disableJoinLink(_:)`: `POST /xrpc/chat.bsky.group.disableJoinLink`
- `editGroup(_:)`: `POST /xrpc/chat.bsky.group.editGroup`
- `editJoinLink(_:)`: `POST /xrpc/chat.bsky.group.editJoinLink`
- `enableJoinLink(_:)`: `POST /xrpc/chat.bsky.group.enableJoinLink`
- `getJoinLinkPreviews(_:)`: `GET /xrpc/chat.bsky.group.getJoinLinkPreviews`
- `listJoinRequests(_:)`: `GET /xrpc/chat.bsky.group.listJoinRequests`
- `listMutualGroups(_:)`: `GET /xrpc/chat.bsky.group.listMutualGroups`
- `rejectJoinRequest(_:)`: `POST /xrpc/chat.bsky.group.rejectJoinRequest`
- `removeMembers(_:)`: `POST /xrpc/chat.bsky.group.removeMembers`
- `requestJoin(_:)`: `POST /xrpc/chat.bsky.group.requestJoin`
- `updateJoinRequestsRead(_:)`: `POST /xrpc/chat.bsky.group.updateJoinRequestsRead`
- `withdrawJoinRequest(_:)`: `POST /xrpc/chat.bsky.group.withdrawJoinRequest`

### `BlueskyContracts2.Chat.Bsky.Moderation`

- `getActorMetadata(_:)`: `GET /xrpc/chat.bsky.moderation.getActorMetadata`
- `getConvo(_:)`: `GET /xrpc/chat.bsky.moderation.getConvo`
- `getConvoMembers(_:)`: `GET /xrpc/chat.bsky.moderation.getConvoMembers`
- `getConvos(_:)`: `GET /xrpc/chat.bsky.moderation.getConvos`
- `getMessageContext(_:)`: `GET /xrpc/chat.bsky.moderation.getMessageContext`
- `updateActorAccess(_:)`: `POST /xrpc/chat.bsky.moderation.updateActorAccess`

### `BlueskyContracts2.Chat.Bsky.Notification`

- `getPreferences()`: `GET /xrpc/chat.bsky.notification.getPreferences`
- `putPreferences(_:)`: `POST /xrpc/chat.bsky.notification.putPreferences`

### `BlueskyContracts2.Com.Atproto.Admin`

- `deleteAccount(_:)`: `POST /xrpc/com.atproto.admin.deleteAccount`
- `disableAccountInvites(_:)`: `POST /xrpc/com.atproto.admin.disableAccountInvites`
- `disableInviteCodes(_:)`: `POST /xrpc/com.atproto.admin.disableInviteCodes`
- `enableAccountInvites(_:)`: `POST /xrpc/com.atproto.admin.enableAccountInvites`
- `getAccountInfo(_:)`: `GET /xrpc/com.atproto.admin.getAccountInfo`
- `getAccountInfos(_:)`: `GET /xrpc/com.atproto.admin.getAccountInfos`
- `getInviteCodes(_:)`: `GET /xrpc/com.atproto.admin.getInviteCodes`
- `getSubjectStatus(_:)`: `GET /xrpc/com.atproto.admin.getSubjectStatus`
- `searchAccounts(_:)`: `GET /xrpc/com.atproto.admin.searchAccounts`
- `sendEmail(_:)`: `POST /xrpc/com.atproto.admin.sendEmail`
- `updateAccountEmail(_:)`: `POST /xrpc/com.atproto.admin.updateAccountEmail`
- `updateAccountHandle(_:)`: `POST /xrpc/com.atproto.admin.updateAccountHandle`
- `updateAccountPassword(_:)`: `POST /xrpc/com.atproto.admin.updateAccountPassword`
- `updateAccountSigningKey(_:)`: `POST /xrpc/com.atproto.admin.updateAccountSigningKey`
- `updateSubjectStatus(_:)`: `POST /xrpc/com.atproto.admin.updateSubjectStatus`

### `BlueskyContracts2.Com.Atproto.Identity`

- `getRecommendedDidCredentials()`: `GET /xrpc/com.atproto.identity.getRecommendedDidCredentials`
- `refreshIdentity(_:)`: `POST /xrpc/com.atproto.identity.refreshIdentity`
- `requestPlcOperationSignature()`: `POST /xrpc/com.atproto.identity.requestPlcOperationSignature`
- `resolveDid(_:)`: `GET /xrpc/com.atproto.identity.resolveDid`
- `resolveHandle(_:)`: `GET /xrpc/com.atproto.identity.resolveHandle`
- `resolveIdentity(_:)`: `GET /xrpc/com.atproto.identity.resolveIdentity`
- `signPlcOperation(_:)`: `POST /xrpc/com.atproto.identity.signPlcOperation`
- `submitPlcOperation(_:)`: `POST /xrpc/com.atproto.identity.submitPlcOperation`
- `updateHandle(_:)`: `POST /xrpc/com.atproto.identity.updateHandle`

### `BlueskyContracts2.Com.Atproto.Label`

- `queryLabels(_:)`: `GET /xrpc/com.atproto.label.queryLabels`

### `BlueskyContracts2.Com.Atproto.Lexicon`

- `resolveLexicon(_:)`: `GET /xrpc/com.atproto.lexicon.resolveLexicon`

### `BlueskyContracts2.Com.Atproto.Managedspace`

- `checkAccess(_:)`: `GET /xrpc/com.atproto.managedspace.checkAccess`

### `BlueskyContracts2.Com.Atproto.Memberspace`

- `listMembers(_:)`: `GET /xrpc/com.atproto.memberspace.listMembers`
- `putMembers(_:)`: `POST /xrpc/com.atproto.memberspace.putMembers`
- `removeMembers(_:)`: `POST /xrpc/com.atproto.memberspace.removeMembers`

### `BlueskyContracts2.Com.Atproto.Moderation`

- `createReport(_:)`: `POST /xrpc/com.atproto.moderation.createReport`

### `BlueskyContracts2.Com.Atproto.Repo`

- `applyWrites(_:)`: `POST /xrpc/com.atproto.repo.applyWrites`
- `createRecord(_:)`: `POST /xrpc/com.atproto.repo.createRecord`
- `deleteRecord(_:)`: `POST /xrpc/com.atproto.repo.deleteRecord`
- `describeRepo(_:)`: `GET /xrpc/com.atproto.repo.describeRepo`
- `getRecord(_:)`: `GET /xrpc/com.atproto.repo.getRecord`
- `importRepo(_:)`: `POST /xrpc/com.atproto.repo.importRepo`
- `listMissingBlobs(_:)`: `GET /xrpc/com.atproto.repo.listMissingBlobs`
- `listRecords(_:)`: `GET /xrpc/com.atproto.repo.listRecords`
- `putRecord(_:)`: `POST /xrpc/com.atproto.repo.putRecord`
- `uploadBlob(_:)`: `POST /xrpc/com.atproto.repo.uploadBlob`

### `BlueskyContracts2.Com.Atproto.Server`

- `activateAccount()`: `POST /xrpc/com.atproto.server.activateAccount`
- `checkAccountStatus()`: `GET /xrpc/com.atproto.server.checkAccountStatus`
- `confirmEmail(_:)`: `POST /xrpc/com.atproto.server.confirmEmail`
- `createAccount(_:)`: `POST /xrpc/com.atproto.server.createAccount`
- `createAppPassword(_:)`: `POST /xrpc/com.atproto.server.createAppPassword`
- `createInviteCode(_:)`: `POST /xrpc/com.atproto.server.createInviteCode`
- `createInviteCodes(_:)`: `POST /xrpc/com.atproto.server.createInviteCodes`
- `createSession(_:)`: `POST /xrpc/com.atproto.server.createSession`
- `deactivateAccount(_:)`: `POST /xrpc/com.atproto.server.deactivateAccount`
- `deleteAccount(_:)`: `POST /xrpc/com.atproto.server.deleteAccount`
- `deleteSession()`: `POST /xrpc/com.atproto.server.deleteSession`
- `describeServer()`: `GET /xrpc/com.atproto.server.describeServer`
- `getAccountInviteCodes(_:)`: `GET /xrpc/com.atproto.server.getAccountInviteCodes`
- `getServiceAuth(_:)`: `GET /xrpc/com.atproto.server.getServiceAuth`
- `getSession()`: `GET /xrpc/com.atproto.server.getSession`
- `listAppPasswords()`: `GET /xrpc/com.atproto.server.listAppPasswords`
- `refreshSession()`: `POST /xrpc/com.atproto.server.refreshSession`
- `requestAccountDelete()`: `POST /xrpc/com.atproto.server.requestAccountDelete`
- `requestEmailConfirmation()`: `POST /xrpc/com.atproto.server.requestEmailConfirmation`
- `requestEmailUpdate()`: `POST /xrpc/com.atproto.server.requestEmailUpdate`
- `requestPasswordReset(_:)`: `POST /xrpc/com.atproto.server.requestPasswordReset`
- `reserveKemKey(_:)`: `POST /xrpc/com.atproto.server.reserveKemKey`
- `reserveSigningKey(_:)`: `POST /xrpc/com.atproto.server.reserveSigningKey`
- `resetPassword(_:)`: `POST /xrpc/com.atproto.server.resetPassword`
- `revokeAppPassword(_:)`: `POST /xrpc/com.atproto.server.revokeAppPassword`
- `updateEmail(_:)`: `POST /xrpc/com.atproto.server.updateEmail`

### `BlueskyContracts2.Com.Atproto.Space`

- `applyWrites(_:)`: `POST /xrpc/com.atproto.space.applyWrites`
- `authorizeSpaceSync(_:)`: `POST /xrpc/com.atproto.space.authorizeSpaceSync`
- `clearRecords(_:)`: `POST /xrpc/com.atproto.space.clearRecords`
- `confirmRegistration(_:)`: `POST /xrpc/com.atproto.space.confirmRegistration`
- `createRecord(_:)`: `POST /xrpc/com.atproto.space.createRecord`
- `createSpace(_:)`: `POST /xrpc/com.atproto.space.createSpace`
- `deleteRecord(_:)`: `POST /xrpc/com.atproto.space.deleteRecord`
- `deleteSpace(_:)`: `POST /xrpc/com.atproto.space.deleteSpace`
- `exportSpaceMeta(_:)`: `GET /xrpc/com.atproto.space.exportSpaceMeta`
- `getBlob(_:)`: `GET /xrpc/com.atproto.space.getBlob`
- `getDelegationToken(_:)`: `GET /xrpc/com.atproto.space.getDelegationToken`
- `getLatestCommit(_:)`: `GET /xrpc/com.atproto.space.getLatestCommit`
- `getRecord(_:)`: `GET /xrpc/com.atproto.space.getRecord`
- `getRepo(_:)`: `GET /xrpc/com.atproto.space.getRepo`
- `getSpace(_:)`: `GET /xrpc/com.atproto.space.getSpace`
- `importRepo(_:)`: `POST /xrpc/com.atproto.space.importRepo`
- `importSpaceMeta(_:)`: `POST /xrpc/com.atproto.space.importSpaceMeta`
- `listBlobs(_:)`: `GET /xrpc/com.atproto.space.listBlobs`
- `listRecords(_:)`: `GET /xrpc/com.atproto.space.listRecords`
- `listRepoOps(_:)`: `GET /xrpc/com.atproto.space.listRepoOps`
- `listSpaces(_:)`: `GET /xrpc/com.atproto.space.listSpaces`
- `listWriters(_:)`: `GET /xrpc/com.atproto.space.listWriters`
- `notifyCredentialsRevoked(_:)`: `POST /xrpc/com.atproto.space.notifyCredentialsRevoked`
- `notifyRepoUpdate(_:)`: `POST /xrpc/com.atproto.space.notifyRepoUpdate`
- `notifySpaceUpdate(_:)`: `POST /xrpc/com.atproto.space.notifySpaceUpdate`
- `putRecord(_:)`: `POST /xrpc/com.atproto.space.putRecord`
- `removeWriter(_:)`: `POST /xrpc/com.atproto.space.removeWriter`
- `updateSpace(_:)`: `POST /xrpc/com.atproto.space.updateSpace`

### `BlueskyContracts2.Com.Atproto.Sync`

- `getBlob(_:)`: `GET /xrpc/com.atproto.sync.getBlob`
- `getBlocks(_:)`: `GET /xrpc/com.atproto.sync.getBlocks`
- `getCheckout(_:)`: `GET /xrpc/com.atproto.sync.getCheckout`
- `getHead(_:)`: `GET /xrpc/com.atproto.sync.getHead`
- `getHostStatus(_:)`: `GET /xrpc/com.atproto.sync.getHostStatus`
- `getLatestCommit(_:)`: `GET /xrpc/com.atproto.sync.getLatestCommit`
- `getRecord(_:)`: `GET /xrpc/com.atproto.sync.getRecord`
- `getRepo(_:)`: `GET /xrpc/com.atproto.sync.getRepo`
- `getRepoStatus(_:)`: `GET /xrpc/com.atproto.sync.getRepoStatus`
- `listBlobs(_:)`: `GET /xrpc/com.atproto.sync.listBlobs`
- `listHosts(_:)`: `GET /xrpc/com.atproto.sync.listHosts`
- `listRepos(_:)`: `GET /xrpc/com.atproto.sync.listRepos`
- `listReposByCollection(_:)`: `GET /xrpc/com.atproto.sync.listReposByCollection`
- `notifyOfUpdate(_:)`: `POST /xrpc/com.atproto.sync.notifyOfUpdate`
- `requestCrawl(_:)`: `POST /xrpc/com.atproto.sync.requestCrawl`

### `BlueskyContracts2.Com.Atproto.Temp`

- `addReservedHandle(_:)`: `POST /xrpc/com.atproto.temp.addReservedHandle`
- `checkHandleAvailability(_:)`: `GET /xrpc/com.atproto.temp.checkHandleAvailability`
- `checkSignupQueue()`: `GET /xrpc/com.atproto.temp.checkSignupQueue`
- `dereferenceScope(_:)`: `GET /xrpc/com.atproto.temp.dereferenceScope`
- `fetchLabels(_:)`: `GET /xrpc/com.atproto.temp.fetchLabels`
- `requestPhoneVerification(_:)`: `POST /xrpc/com.atproto.temp.requestPhoneVerification`
- `revokeAccountCredentials(_:)`: `POST /xrpc/com.atproto.temp.revokeAccountCredentials`

### `BlueskyContracts3.Tools.Ozone.Communication`

- `createTemplate(_:)`: `POST /xrpc/tools.ozone.communication.createTemplate`
- `deleteTemplate(_:)`: `POST /xrpc/tools.ozone.communication.deleteTemplate`
- `listTemplates()`: `GET /xrpc/tools.ozone.communication.listTemplates`
- `updateTemplate(_:)`: `POST /xrpc/tools.ozone.communication.updateTemplate`

### `BlueskyContracts3.Tools.Ozone.Hosting`

- `getAccountHistory(_:)`: `GET /xrpc/tools.ozone.hosting.getAccountHistory`

### `BlueskyContracts3.Tools.Ozone.Inbox`

- `ackPushNotifications(_:)`: `POST /xrpc/tools.ozone.inbox.ackPushNotifications`
- `appealActionedSubject(_:)`: `POST /xrpc/tools.ozone.inbox.appealActionedSubject`
- `claimPushNotifications(_:)`: `POST /xrpc/tools.ozone.inbox.claimPushNotifications`
- `getAccountStatus(_:)`: `GET /xrpc/tools.ozone.inbox.getAccountStatus`
- `getActionedSubject(_:)`: `GET /xrpc/tools.ozone.inbox.getActionedSubject`
- `getNotificationPreferences(_:)`: `GET /xrpc/tools.ozone.inbox.getNotificationPreferences`
- `getPushPreference(_:)`: `GET /xrpc/tools.ozone.inbox.getPushPreference`
- `getReport(_:)`: `GET /xrpc/tools.ozone.inbox.getReport`
- `getUnreadCount(_:)`: `GET /xrpc/tools.ozone.inbox.getUnreadCount`
- `listActionedSubjects(_:)`: `GET /xrpc/tools.ozone.inbox.listActionedSubjects`
- `listNotifications(_:)`: `GET /xrpc/tools.ozone.inbox.listNotifications`
- `listReports(_:)`: `GET /xrpc/tools.ozone.inbox.listReports`
- `putNotificationPreferences(_:)`: `POST /xrpc/tools.ozone.inbox.putNotificationPreferences`
- `updateSeen(_:)`: `POST /xrpc/tools.ozone.inbox.updateSeen`

### `BlueskyContracts3.Tools.Ozone.Moderation`

- `cancelScheduledActions(_:)`: `POST /xrpc/tools.ozone.moderation.cancelScheduledActions`
- `emitEvent(_:)`: `POST /xrpc/tools.ozone.moderation.emitEvent`
- `emitEvents(_:)`: `POST /xrpc/tools.ozone.moderation.emitEvents`
- `getAccountPreferences(_:)`: `GET /xrpc/tools.ozone.moderation.getAccountPreferences`
- `getAccountTimeline(_:)`: `GET /xrpc/tools.ozone.moderation.getAccountTimeline`
- `getEvent(_:)`: `GET /xrpc/tools.ozone.moderation.getEvent`
- `getRecord(_:)`: `GET /xrpc/tools.ozone.moderation.getRecord`
- `getRecords(_:)`: `GET /xrpc/tools.ozone.moderation.getRecords`
- `getRepo(_:)`: `GET /xrpc/tools.ozone.moderation.getRepo`
- `getReporterStats(_:)`: `GET /xrpc/tools.ozone.moderation.getReporterStats`
- `getRepos(_:)`: `GET /xrpc/tools.ozone.moderation.getRepos`
- `getSubjects(_:)`: `GET /xrpc/tools.ozone.moderation.getSubjects`
- `listScheduledActions(_:)`: `POST /xrpc/tools.ozone.moderation.listScheduledActions`
- `queryEvents(_:)`: `GET /xrpc/tools.ozone.moderation.queryEvents`
- `queryStatuses(_:)`: `GET /xrpc/tools.ozone.moderation.queryStatuses`
- `scheduleAction(_:)`: `POST /xrpc/tools.ozone.moderation.scheduleAction`
- `searchRepos(_:)`: `GET /xrpc/tools.ozone.moderation.searchRepos`

### `BlueskyContracts3.Tools.Ozone.Queue`

- `assignModerator(_:)`: `POST /xrpc/tools.ozone.queue.assignModerator`
- `createQueue(_:)`: `POST /xrpc/tools.ozone.queue.createQueue`
- `deleteQueue(_:)`: `POST /xrpc/tools.ozone.queue.deleteQueue`
- `getAssignments(_:)`: `GET /xrpc/tools.ozone.queue.getAssignments`
- `listQueues(_:)`: `GET /xrpc/tools.ozone.queue.listQueues`
- `routeReports(_:)`: `POST /xrpc/tools.ozone.queue.routeReports`
- `unassignModerator(_:)`: `POST /xrpc/tools.ozone.queue.unassignModerator`
- `updateQueue(_:)`: `POST /xrpc/tools.ozone.queue.updateQueue`

### `BlueskyContracts3.Tools.Ozone.Report`

- `assignModerator(_:)`: `POST /xrpc/tools.ozone.report.assignModerator`
- `closeReports(_:)`: `POST /xrpc/tools.ozone.report.closeReports`
- `createActivity(_:)`: `POST /xrpc/tools.ozone.report.createActivity`
- `getAssignments(_:)`: `GET /xrpc/tools.ozone.report.getAssignments`
- `getHistoricalStats(_:)`: `GET /xrpc/tools.ozone.report.getHistoricalStats`
- `getLatestReport()`: `GET /xrpc/tools.ozone.report.getLatestReport`
- `getLiveStats(_:)`: `GET /xrpc/tools.ozone.report.getLiveStats`
- `getReport(_:)`: `GET /xrpc/tools.ozone.report.getReport`
- `getStatGroupDetails(_:)`: `GET /xrpc/tools.ozone.report.getStatGroupDetails`
- `listActivities(_:)`: `GET /xrpc/tools.ozone.report.listActivities`
- `queryActivities(_:)`: `GET /xrpc/tools.ozone.report.queryActivities`
- `queryModeratorActivity(_:)`: `GET /xrpc/tools.ozone.report.queryModeratorActivity`
- `queryReports(_:)`: `GET /xrpc/tools.ozone.report.queryReports`
- `reassignQueue(_:)`: `POST /xrpc/tools.ozone.report.reassignQueue`
- `refreshStats(_:)`: `POST /xrpc/tools.ozone.report.refreshStats`
- `unassignModerator(_:)`: `POST /xrpc/tools.ozone.report.unassignModerator`

### `BlueskyContracts3.Tools.Ozone.Safelink`

- `addRule(_:)`: `POST /xrpc/tools.ozone.safelink.addRule`
- `queryEvents(_:)`: `POST /xrpc/tools.ozone.safelink.queryEvents`
- `queryRules(_:)`: `POST /xrpc/tools.ozone.safelink.queryRules`
- `removeRule(_:)`: `POST /xrpc/tools.ozone.safelink.removeRule`
- `syncSource(_:)`: `POST /xrpc/tools.ozone.safelink.syncSource`
- `updateRule(_:)`: `POST /xrpc/tools.ozone.safelink.updateRule`

### `BlueskyContracts3.Tools.Ozone.Server`

- `getCapabilities()`: `GET /xrpc/tools.ozone.server.getCapabilities`
- `getConfig()`: `GET /xrpc/tools.ozone.server.getConfig`

### `BlueskyContracts3.Tools.Ozone.Set`

- `addValues(_:)`: `POST /xrpc/tools.ozone.set.addValues`
- `deleteSet(_:)`: `POST /xrpc/tools.ozone.set.deleteSet`
- `deleteValues(_:)`: `POST /xrpc/tools.ozone.set.deleteValues`
- `getValues(_:)`: `GET /xrpc/tools.ozone.set.getValues`
- `querySets(_:)`: `GET /xrpc/tools.ozone.set.querySets`
- `upsertSet(_:)`: `POST /xrpc/tools.ozone.set.upsertSet`

### `BlueskyContracts3.Tools.Ozone.Setting`

- `listOptions(_:)`: `GET /xrpc/tools.ozone.setting.listOptions`
- `removeOptions(_:)`: `POST /xrpc/tools.ozone.setting.removeOptions`
- `upsertOption(_:)`: `POST /xrpc/tools.ozone.setting.upsertOption`

### `BlueskyContracts3.Tools.Ozone.Signature`

- `findCorrelation(_:)`: `GET /xrpc/tools.ozone.signature.findCorrelation`
- `findRelatedAccounts(_:)`: `GET /xrpc/tools.ozone.signature.findRelatedAccounts`
- `searchAccounts(_:)`: `GET /xrpc/tools.ozone.signature.searchAccounts`

### `BlueskyContracts3.Tools.Ozone.Team`

- `addMember(_:)`: `POST /xrpc/tools.ozone.team.addMember`
- `deleteMember(_:)`: `POST /xrpc/tools.ozone.team.deleteMember`
- `listMembers(_:)`: `GET /xrpc/tools.ozone.team.listMembers`
- `listOnlineMembers(_:)`: `GET /xrpc/tools.ozone.team.listOnlineMembers`
- `updateMember(_:)`: `POST /xrpc/tools.ozone.team.updateMember`

### `BlueskyContracts3.Tools.Ozone.Verification`

- `grantVerifications(_:)`: `POST /xrpc/tools.ozone.verification.grantVerifications`
- `listVerifications(_:)`: `GET /xrpc/tools.ozone.verification.listVerifications`
- `revokeVerifications(_:)`: `POST /xrpc/tools.ozone.verification.revokeVerifications`

## Laws

- `Bluesky.API.Laws.answers(_:_:at:as:)`
- `Bluesky.API.Laws.reads(_:)`

## Notice

The Lexicons under `Tests/Fixtures/lexicons` are Bluesky's, from [bluesky-social/bsky](https://github.com/bluesky-social/bsky) (`app`, `chat`) at 0903fac8 and [bluesky-social/atproto](https://github.com/bluesky-social/atproto) (`com`, `tools`) at 6470e09f, under the MIT or Apache 2.0 licence; the licence texts are in `Tests/Fixtures/lexicons/licences`. The sources in the `Generated` folders under `Sources` are written from them.
