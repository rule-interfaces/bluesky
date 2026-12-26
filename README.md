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

## Operations

### `Bluesky.API.App.Bsky.Actor`

- `getPreferences()`: `GET /`
- `getProfile(_:)`: `GET /`
- `getProfiles(_:)`: `GET /`
- `getSuggestions(_:)`: `GET /`
- `putPreferences(_:)`: `POST /`
- `searchActors(_:)`: `GET /`
- `searchActorsTypeahead(_:)`: `GET /`

### `Bluesky.API.App.Bsky.Ageassurance`

- `begin(_:)`: `POST /`
- `getConfig()`: `GET /`
- `getState(_:)`: `GET /`

### `Bluesky.API.App.Bsky.Bookmark`

- `createBookmark(_:)`: `POST /`
- `deleteBookmark(_:)`: `POST /`
- `getBookmarks(_:)`: `GET /`

### `Bluesky.API.App.Bsky.Contact`

- `dismissMatch(_:)`: `POST /`
- `getMatches(_:)`: `GET /`
- `getSyncStatus()`: `GET /`
- `importContacts(_:)`: `POST /`
- `removeData(_:)`: `POST /`
- `sendNotification(_:)`: `POST /`
- `startPhoneVerification(_:)`: `POST /`
- `verifyPhone(_:)`: `POST /`

### `Bluesky.API.App.Bsky.Draft`

- `createDraft(_:)`: `POST /`
- `deleteDraft(_:)`: `POST /`
- `getDrafts(_:)`: `GET /`
- `updateDraft(_:)`: `POST /`

### `Bluesky.API.App.Bsky.EmbedValue`

- `getEmbedExternalView(_:)`: `GET /`

### `Bluesky.API.App.Bsky.Feed`

- `describeFeedGenerator()`: `GET /`
- `getActorFeeds(_:)`: `GET /`
- `getActorLikes(_:)`: `GET /`
- `getAuthorFeed(_:)`: `GET /`
- `getFeed(_:)`: `GET /`
- `getFeedGenerator(_:)`: `GET /`
- `getFeedGenerators(_:)`: `GET /`
- `getFeedSkeleton(_:)`: `GET /`
- `getLikes(_:)`: `GET /`
- `getListFeed(_:)`: `GET /`
- `getPostThread(_:)`: `GET /`
- `getPostVersions(_:)`: `GET /`
- `getPosts(_:)`: `GET /`
- `getQuotes(_:)`: `GET /`
- `getRepostedBy(_:)`: `GET /`
- `getSuggestedFeeds(_:)`: `GET /`
- `getTimeline(_:)`: `GET /`
- `searchPosts(_:)`: `GET /`
- `searchPostsV2(_:)`: `GET /`
- `searchTopics(_:)`: `GET /`
- `sendInteractions(_:)`: `POST /`

### `Bluesky.API.App.Bsky.Graph`

- `getActorStarterPacks(_:)`: `GET /`
- `getBlocks(_:)`: `GET /`
- `getFollowers(_:)`: `GET /`
- `getFollows(_:)`: `GET /`
- `getKnownFollowers(_:)`: `GET /`
- `getList(_:)`: `GET /`
- `getListBlocks(_:)`: `GET /`
- `getListMutes(_:)`: `GET /`
- `getLists(_:)`: `GET /`
- `getListsWithMembership(_:)`: `GET /`
- `getMutes(_:)`: `GET /`
- `getRelationships(_:)`: `GET /`
- `getStarterPack(_:)`: `GET /`
- `getStarterPacks(_:)`: `GET /`
- `getStarterPacksWithMembership(_:)`: `GET /`
- `getSuggestedFollowsByActor(_:)`: `GET /`
- `muteActor(_:)`: `POST /`
- `muteActorList(_:)`: `POST /`
- `muteThread(_:)`: `POST /`
- `searchStarterPacks(_:)`: `GET /`
- `searchStarterPacksV2(_:)`: `GET /`
- `unmuteActor(_:)`: `POST /`
- `unmuteActorList(_:)`: `POST /`
- `unmuteThread(_:)`: `POST /`

### `Bluesky.API.App.Bsky.Labeler`

- `getServices(_:)`: `GET /`

### `Bluesky.API.App.Bsky.Notification`

- `getGroupedNotifications(_:)`: `GET /`
- `getPreferences()`: `GET /`
- `getUnreadCount(_:)`: `GET /`
- `listActivitySubscriptions(_:)`: `GET /`
- `listNotifications(_:)`: `GET /`
- `putActivitySubscription(_:)`: `POST /`
- `putPreferences(_:)`: `POST /`
- `putPreferencesV2(_:)`: `POST /`
- `registerPush(_:)`: `POST /`
- `unregisterPush(_:)`: `POST /`
- `updateSeen(_:)`: `POST /`

### `Bluesky.API.App.Bsky.Unspecced`

- `getAgeAssuranceState()`: `GET /`
- `getAtmosphereActivityRecommendations(_:)`: `GET /`
- `getAtmosphereApps(_:)`: `GET /`
- `getAtmosphereExploreArticleRecommendations(_:)`: `GET /`
- `getAtmosphereExploreGalleryRecommendations(_:)`: `GET /`
- `getAtmosphereExplorePublicationRecommendations(_:)`: `GET /`
- `getAtmosphereExploreTab(_:)`: `GET /`
- `getAtmosphereRecommendations(_:)`: `GET /`
- `getAtmosphereRecommendedActivity(_:)`: `GET /`
- `getAtmosphereRecordView(_:)`: `GET /`
- `getAtmosphereRecordViews(_:)`: `POST /`
- `getAtmosphereTimelineV2(_:)`: `GET /`
- `getConfig()`: `GET /`
- `getOnboardingSuggestedStarterPacks(_:)`: `GET /`
- `getOnboardingSuggestedStarterPacksSkeleton(_:)`: `GET /`
- `getOnboardingSuggestedUsersSkeleton(_:)`: `GET /`
- `getPopularFeedGenerators(_:)`: `GET /`
- `getPostThreadOtherV2(_:)`: `GET /`
- `getPostThreadV2(_:)`: `GET /`
- `getSuggestedFeeds(_:)`: `GET /`
- `getSuggestedFeedsSkeleton(_:)`: `GET /`
- `getSuggestedOnboardingUsers(_:)`: `GET /`
- `getSuggestedStarterPacks(_:)`: `GET /`
- `getSuggestedStarterPacksSkeleton(_:)`: `GET /`
- `getSuggestedUsers(_:)`: `GET /`
- `getSuggestedUsersForDiscover(_:)`: `GET /`
- `getSuggestedUsersForDiscoverSkeleton(_:)`: `GET /`
- `getSuggestedUsersForExplore(_:)`: `GET /`
- `getSuggestedUsersForExploreSkeleton(_:)`: `GET /`
- `getSuggestedUsersForSeeMore(_:)`: `GET /`
- `getSuggestedUsersForSeeMoreSkeleton(_:)`: `GET /`
- `getSuggestedUsersSkeleton(_:)`: `GET /`
- `getSuggestionsSkeleton(_:)`: `GET /`
- `getTaggedSuggestions()`: `GET /`
- `getTrendingTopics(_:)`: `GET /`
- `getTrends(_:)`: `GET /`
- `getTrendsSkeleton(_:)`: `GET /`
- `initAgeAssurance(_:)`: `POST /`
- `searchActorsSkeleton(_:)`: `GET /`
- `searchPostsSkeleton(_:)`: `GET /`
- `searchStarterPacksSkeleton(_:)`: `GET /`

### `Bluesky.API.App.Bsky.Video`

- `abortUpload(_:)`: `POST /`
- `finishUpload(_:)`: `POST /`
- `getJobStatus(_:)`: `GET /`
- `getUploadLimits()`: `GET /`
- `getUploadStatus(_:)`: `GET /`
- `startUpload(_:)`: `POST /`
- `uploadPart(_:_:)`: `POST /`
- `uploadVideo(_:_:)`: `POST /`

### `Bluesky.API.Chat.Bsky.Actor`

- `deleteAccount()`: `POST /`
- `exportAccountData()`: `GET /`
- `getStatus()`: `GET /`

### `Bluesky.API.Chat.Bsky.Convo`

- `acceptConvo(_:)`: `POST /`
- `addReaction(_:)`: `POST /`
- `deleteMessageForSelf(_:)`: `POST /`
- `getConvo(_:)`: `GET /`
- `getConvoAvailability(_:)`: `GET /`
- `getConvoForMembers(_:)`: `GET /`
- `getConvoMembers(_:)`: `GET /`
- `getLog(_:)`: `GET /`
- `getMessages(_:)`: `GET /`
- `getUnreadCounts(_:)`: `GET /`
- `leaveConvo(_:)`: `POST /`
- `listConvoRequests(_:)`: `GET /`
- `listConvos(_:)`: `GET /`
- `lockConvo(_:)`: `POST /`
- `muteConvo(_:)`: `POST /`
- `removeReaction(_:)`: `POST /`
- `sendMessage(_:)`: `POST /`
- `sendMessageBatch(_:)`: `POST /`
- `unlockConvo(_:)`: `POST /`
- `unmuteConvo(_:)`: `POST /`
- `updateAllRead(_:)`: `POST /`
- `updateRead(_:)`: `POST /`

### `Bluesky.API.Chat.Bsky.Group`

- `addMembers(_:)`: `POST /`
- `approveJoinRequest(_:)`: `POST /`
- `createGroup(_:)`: `POST /`
- `createJoinLink(_:)`: `POST /`
- `disableJoinLink(_:)`: `POST /`
- `editGroup(_:)`: `POST /`
- `editJoinLink(_:)`: `POST /`
- `enableJoinLink(_:)`: `POST /`
- `getJoinLinkPreviews(_:)`: `GET /`
- `listJoinRequests(_:)`: `GET /`
- `listMutualGroups(_:)`: `GET /`
- `rejectJoinRequest(_:)`: `POST /`
- `removeMembers(_:)`: `POST /`
- `requestJoin(_:)`: `POST /`
- `updateJoinRequestsRead(_:)`: `POST /`
- `withdrawJoinRequest(_:)`: `POST /`

### `Bluesky.API.Chat.Bsky.Moderation`

- `getActorMetadata(_:)`: `GET /`
- `getConvo(_:)`: `GET /`
- `getConvoMembers(_:)`: `GET /`
- `getConvos(_:)`: `GET /`
- `getMessageContext(_:)`: `GET /`
- `updateActorAccess(_:)`: `POST /`

### `Bluesky.API.Chat.Bsky.Notification`

- `getPreferences()`: `GET /`
- `putPreferences(_:)`: `POST /`

### `Bluesky.API.Com.Atproto.Admin`

- `deleteAccount(_:)`: `POST /`
- `disableAccountInvites(_:)`: `POST /`
- `disableInviteCodes(_:)`: `POST /`
- `enableAccountInvites(_:)`: `POST /`
- `getAccountInfo(_:)`: `GET /`
- `getAccountInfos(_:)`: `GET /`
- `getInviteCodes(_:)`: `GET /`
- `getSubjectStatus(_:)`: `GET /`
- `searchAccounts(_:)`: `GET /`
- `sendEmail(_:)`: `POST /`
- `updateAccountEmail(_:)`: `POST /`
- `updateAccountHandle(_:)`: `POST /`
- `updateAccountPassword(_:)`: `POST /`
- `updateAccountSigningKey(_:)`: `POST /`
- `updateSubjectStatus(_:)`: `POST /`

### `Bluesky.API.Com.Atproto.Identity`

- `getRecommendedDidCredentials()`: `GET /`
- `refreshIdentity(_:)`: `POST /`
- `requestPlcOperationSignature()`: `POST /`
- `resolveDid(_:)`: `GET /`
- `resolveHandle(_:)`: `GET /`
- `resolveIdentity(_:)`: `GET /`
- `signPlcOperation(_:)`: `POST /`
- `submitPlcOperation(_:)`: `POST /`
- `updateHandle(_:)`: `POST /`

### `Bluesky.API.Com.Atproto.Label`

- `queryLabels(_:)`: `GET /`

### `Bluesky.API.Com.Atproto.Lexicon`

- `resolveLexicon(_:)`: `GET /`

### `Bluesky.API.Com.Atproto.Managedspace`

- `checkAccess(_:)`: `GET /`

### `Bluesky.API.Com.Atproto.Memberspace`

- `listMembers(_:)`: `GET /`
- `putMembers(_:)`: `POST /`
- `removeMembers(_:)`: `POST /`

### `Bluesky.API.Com.Atproto.Moderation`

- `createReport(_:)`: `POST /`

### `Bluesky.API.Com.Atproto.Repo`

- `applyWrites(_:)`: `POST /`
- `createRecord(_:)`: `POST /`
- `deleteRecord(_:)`: `POST /`
- `describeRepo(_:)`: `GET /`
- `getRecord(_:)`: `GET /`
- `importRepo(_:)`: `POST /`
- `listMissingBlobs(_:)`: `GET /`
- `listRecords(_:)`: `GET /`
- `putRecord(_:)`: `POST /`
- `uploadBlob(_:)`: `POST /`

### `Bluesky.API.Com.Atproto.Server`

- `activateAccount()`: `POST /`
- `checkAccountStatus()`: `GET /`
- `confirmEmail(_:)`: `POST /`
- `createAccount(_:)`: `POST /`
- `createAppPassword(_:)`: `POST /`
- `createInviteCode(_:)`: `POST /`
- `createInviteCodes(_:)`: `POST /`
- `createSession(_:)`: `POST /`
- `deactivateAccount(_:)`: `POST /`
- `deleteAccount(_:)`: `POST /`
- `deleteSession()`: `POST /`
- `describeServer()`: `GET /`
- `getAccountInviteCodes(_:)`: `GET /`
- `getServiceAuth(_:)`: `GET /`
- `getSession()`: `GET /`
- `listAppPasswords()`: `GET /`
- `refreshSession()`: `POST /`
- `requestAccountDelete()`: `POST /`
- `requestEmailConfirmation()`: `POST /`
- `requestEmailUpdate()`: `POST /`
- `requestPasswordReset(_:)`: `POST /`
- `reserveKemKey(_:)`: `POST /`
- `reserveSigningKey(_:)`: `POST /`
- `resetPassword(_:)`: `POST /`
- `revokeAppPassword(_:)`: `POST /`
- `updateEmail(_:)`: `POST /`

### `Bluesky.API.Com.Atproto.Space`

- `applyWrites(_:)`: `POST /`
- `authorizeSpaceSync(_:)`: `POST /`
- `clearRecords(_:)`: `POST /`
- `confirmRegistration(_:)`: `POST /`
- `createRecord(_:)`: `POST /`
- `createSpace(_:)`: `POST /`
- `deleteRecord(_:)`: `POST /`
- `deleteSpace(_:)`: `POST /`
- `exportSpaceMeta(_:)`: `GET /`
- `getBlob(_:)`: `GET /`
- `getDelegationToken(_:)`: `GET /`
- `getLatestCommit(_:)`: `GET /`
- `getRecord(_:)`: `GET /`
- `getRepo(_:)`: `GET /`
- `getSpace(_:)`: `GET /`
- `importRepo(_:)`: `POST /`
- `importSpaceMeta(_:)`: `POST /`
- `listBlobs(_:)`: `GET /`
- `listRecords(_:)`: `GET /`
- `listRepoOps(_:)`: `GET /`
- `listSpaces(_:)`: `GET /`
- `listWriters(_:)`: `GET /`
- `notifyCredentialsRevoked(_:)`: `POST /`
- `notifyRepoUpdate(_:)`: `POST /`
- `notifySpaceUpdate(_:)`: `POST /`
- `putRecord(_:)`: `POST /`
- `removeWriter(_:)`: `POST /`
- `updateSpace(_:)`: `POST /`

### `Bluesky.API.Com.Atproto.Sync`

- `getBlob(_:)`: `GET /`
- `getBlocks(_:)`: `GET /`
- `getCheckout(_:)`: `GET /`
- `getHead(_:)`: `GET /`
- `getHostStatus(_:)`: `GET /`
- `getLatestCommit(_:)`: `GET /`
- `getRecord(_:)`: `GET /`
- `getRepo(_:)`: `GET /`
- `getRepoStatus(_:)`: `GET /`
- `listBlobs(_:)`: `GET /`
- `listHosts(_:)`: `GET /`
- `listRepos(_:)`: `GET /`
- `listReposByCollection(_:)`: `GET /`
- `notifyOfUpdate(_:)`: `POST /`
- `requestCrawl(_:)`: `POST /`

### `Bluesky.API.Com.Atproto.Temp`

- `addReservedHandle(_:)`: `POST /`
- `checkHandleAvailability(_:)`: `GET /`
- `checkSignupQueue()`: `GET /`
- `dereferenceScope(_:)`: `GET /`
- `fetchLabels(_:)`: `GET /`
- `requestPhoneVerification(_:)`: `POST /`
- `revokeAccountCredentials(_:)`: `POST /`

### `Bluesky.API.Tools.Ozone.Communication`

- `createTemplate(_:)`: `POST /`
- `deleteTemplate(_:)`: `POST /`
- `listTemplates()`: `GET /`
- `updateTemplate(_:)`: `POST /`

### `Bluesky.API.Tools.Ozone.Hosting`

- `getAccountHistory(_:)`: `GET /`

### `Bluesky.API.Tools.Ozone.Inbox`

- `ackPushNotifications(_:)`: `POST /`
- `appealActionedSubject(_:)`: `POST /`
- `claimPushNotifications(_:)`: `POST /`
- `getAccountStatus(_:)`: `GET /`
- `getActionedSubject(_:)`: `GET /`
- `getNotificationPreferences(_:)`: `GET /`
- `getPushPreference(_:)`: `GET /`
- `getReport(_:)`: `GET /`
- `getUnreadCount(_:)`: `GET /`
- `listActionedSubjects(_:)`: `GET /`
- `listNotifications(_:)`: `GET /`
- `listReports(_:)`: `GET /`
- `putNotificationPreferences(_:)`: `POST /`
- `updateSeen(_:)`: `POST /`

### `Bluesky.API.Tools.Ozone.Moderation`

- `cancelScheduledActions(_:)`: `POST /`
- `emitEvent(_:)`: `POST /`
- `emitEvents(_:)`: `POST /`
- `getAccountPreferences(_:)`: `GET /`
- `getAccountTimeline(_:)`: `GET /`
- `getEvent(_:)`: `GET /`
- `getRecord(_:)`: `GET /`
- `getRecords(_:)`: `GET /`
- `getRepo(_:)`: `GET /`
- `getReporterStats(_:)`: `GET /`
- `getRepos(_:)`: `GET /`
- `getSubjects(_:)`: `GET /`
- `listScheduledActions(_:)`: `POST /`
- `queryEvents(_:)`: `GET /`
- `queryStatuses(_:)`: `GET /`
- `scheduleAction(_:)`: `POST /`
- `searchRepos(_:)`: `GET /`

### `Bluesky.API.Tools.Ozone.Queue`

- `assignModerator(_:)`: `POST /`
- `createQueue(_:)`: `POST /`
- `deleteQueue(_:)`: `POST /`
- `getAssignments(_:)`: `GET /`
- `listQueues(_:)`: `GET /`
- `routeReports(_:)`: `POST /`
- `unassignModerator(_:)`: `POST /`
- `updateQueue(_:)`: `POST /`

### `Bluesky.API.Tools.Ozone.Report`

- `assignModerator(_:)`: `POST /`
- `closeReports(_:)`: `POST /`
- `createActivity(_:)`: `POST /`
- `getAssignments(_:)`: `GET /`
- `getHistoricalStats(_:)`: `GET /`
- `getLatestReport()`: `GET /`
- `getLiveStats(_:)`: `GET /`
- `getReport(_:)`: `GET /`
- `getStatGroupDetails(_:)`: `GET /`
- `listActivities(_:)`: `GET /`
- `queryActivities(_:)`: `GET /`
- `queryModeratorActivity(_:)`: `GET /`
- `queryReports(_:)`: `GET /`
- `reassignQueue(_:)`: `POST /`
- `refreshStats(_:)`: `POST /`
- `unassignModerator(_:)`: `POST /`

### `Bluesky.API.Tools.Ozone.Safelink`

- `addRule(_:)`: `POST /`
- `queryEvents(_:)`: `POST /`
- `queryRules(_:)`: `POST /`
- `removeRule(_:)`: `POST /`
- `syncSource(_:)`: `POST /`
- `updateRule(_:)`: `POST /`

### `Bluesky.API.Tools.Ozone.Server`

- `getCapabilities()`: `GET /`
- `getConfig()`: `GET /`

### `Bluesky.API.Tools.Ozone.Set`

- `addValues(_:)`: `POST /`
- `deleteSet(_:)`: `POST /`
- `deleteValues(_:)`: `POST /`
- `getValues(_:)`: `GET /`
- `querySets(_:)`: `GET /`
- `upsertSet(_:)`: `POST /`

### `Bluesky.API.Tools.Ozone.Setting`

- `listOptions(_:)`: `GET /`
- `removeOptions(_:)`: `POST /`
- `upsertOption(_:)`: `POST /`

### `Bluesky.API.Tools.Ozone.Signature`

- `findCorrelation(_:)`: `GET /`
- `findRelatedAccounts(_:)`: `GET /`
- `searchAccounts(_:)`: `GET /`

### `Bluesky.API.Tools.Ozone.Team`

- `addMember(_:)`: `POST /`
- `deleteMember(_:)`: `POST /`
- `listMembers(_:)`: `GET /`
- `listOnlineMembers(_:)`: `GET /`
- `updateMember(_:)`: `POST /`

### `Bluesky.API.Tools.Ozone.Verification`

- `grantVerifications(_:)`: `POST /`
- `listVerifications(_:)`: `GET /`
- `revokeVerifications(_:)`: `POST /`

## Laws

- `Bluesky.API.Laws.answers(_:_:at:as:)`
- `Bluesky.API.Laws.reads(_:)`

## Notice

The Lexicons under `Tests/Fixtures/lexicons` are Bluesky's, from [bluesky-social/bsky](https://github.com/bluesky-social/bsky) (`app`, `chat`) at 0903fac8 and [bluesky-social/atproto](https://github.com/bluesky-social/atproto) (`com`, `tools`) at 6470e09f, under the MIT or Apache 2.0 licence; the licence texts are in `Tests/Fixtures/lexicons/licences`. The sources in the `Generated` folders under `Sources` are written from them.
