public import Byte
public import JSON

extension Bluesky.Path {
    public struct App: Sendable {
        let contract: Bluesky.API
        public var bsky: Bluesky.Path.App.Bsky { .init(contract: contract) }

        public struct Bsky: Sendable {
            let contract: Bluesky.API
            public var actor: Bluesky.Path.App.Bsky.Actor { .init(contract: contract) }
            public var ageassurance: Bluesky.Path.App.Bsky.Ageassurance { .init(contract: contract) }
            public var bookmark: Bluesky.Path.App.Bsky.Bookmark { .init(contract: contract) }
            public var contact: Bluesky.Path.App.Bsky.Contact { .init(contract: contract) }
            public var draft: Bluesky.Path.App.Bsky.Draft { .init(contract: contract) }
            public var embed: Bluesky.Path.App.Bsky.Embed { .init(contract: contract) }
            public var feed: Bluesky.Path.App.Bsky.Feed { .init(contract: contract) }
            public var graph: Bluesky.Path.App.Bsky.Graph { .init(contract: contract) }
            public var labeler: Bluesky.Path.App.Bsky.Labeler { .init(contract: contract) }
            public var notification: Bluesky.Path.App.Bsky.Notification { .init(contract: contract) }
            public var unspecced: Bluesky.Path.App.Bsky.Unspecced { .init(contract: contract) }
            public var video: Bluesky.Path.App.Bsky.Video { .init(contract: contract) }

            public struct Actor: Sendable {
                let contract: Bluesky.API
                public func getPreferences() async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Actor.Reply.GetPreferences { try await self.contract.app.bsky.actor.getPreferences() }
                public func getProfile(actor: String) async throws(Bluesky.Failure) -> Bluesky.AppBskyActorDefsProfileViewDetailed {
                    try await self.contract.app.bsky.actor.getProfile(Bluesky.API.App.Bsky.Actor.Request.GetProfileQuery(actor: actor))
                }
                public func getProfiles(actors: [String]) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Actor.Reply.GetProfiles {
                    try await self.contract.app.bsky.actor.getProfiles(Bluesky.API.App.Bsky.Actor.Request.GetProfilesQuery(actors: actors))
                }
                public func getSuggestions(limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Actor.Reply.GetSuggestions {
                    try await self.contract.app.bsky.actor.getSuggestions(Bluesky.API.App.Bsky.Actor.Request.GetSuggestionsQuery(limit: limit, cursor: cursor))
                }
                public func putPreferences(preferences: [Bluesky.API.App.Bsky.Actor.Request.PutPreferences.Preferences]) async throws(Bluesky.Failure) {
                    try await self.contract.app.bsky.actor.putPreferences(Bluesky.API.App.Bsky.Actor.Request.PutPreferences(preferences: preferences))
                }
                public func searchActors(
                    term: String? = nil,
                    q: String? = nil,
                    limit: Int64? = nil,
                    cursor: String? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Actor.Reply.SearchActors {
                    try await self.contract.app.bsky.actor.searchActors(Bluesky.API.App.Bsky.Actor.Request.SearchActorsQuery(term: term, q: q, limit: limit, cursor: cursor))
                }
                public func searchActorsTypeahead(term: String? = nil, q: String? = nil, limit: Int64? = nil) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Actor.Reply.SearchActorsTypeahead {
                    try await self.contract.app.bsky.actor.searchActorsTypeahead(Bluesky.API.App.Bsky.Actor.Request.SearchActorsTypeaheadQuery(term: term, q: q, limit: limit))
                }
            }

            public struct Ageassurance: Sendable {
                let contract: Bluesky.API
                public func begin(email: String, language: String, countryCode: String, regionCode: String? = nil) async throws(Bluesky.Failure) -> Bluesky.AppBskyAgeassuranceDefsState {
                    try await self.contract.app.bsky.ageassurance.begin(
                        Bluesky.API.App.Bsky.Ageassurance.Request.Begin(email: email, language: language, countryCode: countryCode, regionCode: regionCode)
                    )
                }
                public func getConfig() async throws(Bluesky.Failure) -> Bluesky.AppBskyAgeassuranceDefsConfig { try await self.contract.app.bsky.ageassurance.getConfig() }
                public func getState(countryCode: String, regionCode: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Ageassurance.Reply.GetState {
                    try await self.contract.app.bsky.ageassurance.getState(Bluesky.API.App.Bsky.Ageassurance.Request.GetStateQuery(countryCode: countryCode, regionCode: regionCode))
                }
            }

            public struct Bookmark: Sendable {
                let contract: Bluesky.API
                public func createBookmark(uri: String, cid: String) async throws(Bluesky.Failure) {
                    try await self.contract.app.bsky.bookmark.createBookmark(Bluesky.API.App.Bsky.Bookmark.Request.CreateBookmark(uri: uri, cid: cid))
                }
                public func deleteBookmark(uri: String) async throws(Bluesky.Failure) {
                    try await self.contract.app.bsky.bookmark.deleteBookmark(Bluesky.API.App.Bsky.Bookmark.Request.DeleteBookmark(uri: uri))
                }
                public func getBookmarks(limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Bookmark.Reply.GetBookmarks {
                    try await self.contract.app.bsky.bookmark.getBookmarks(Bluesky.API.App.Bsky.Bookmark.Request.GetBookmarksQuery(limit: limit, cursor: cursor))
                }
            }

            public struct Contact: Sendable {
                let contract: Bluesky.API
                public func dismissMatch(subject: String) async throws(Bluesky.Failure) -> JSON {
                    try await self.contract.app.bsky.contact.dismissMatch(Bluesky.API.App.Bsky.Contact.Request.DismissMatch(subject: subject))
                }
                public func getMatches(limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Contact.Reply.GetMatches {
                    try await self.contract.app.bsky.contact.getMatches(Bluesky.API.App.Bsky.Contact.Request.GetMatchesQuery(limit: limit, cursor: cursor))
                }
                public func getSyncStatus() async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Contact.Reply.GetSyncStatus { try await self.contract.app.bsky.contact.getSyncStatus() }
                public func importContacts(token: String, contacts: [String]) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Contact.Reply.ImportContacts {
                    try await self.contract.app.bsky.contact.importContacts(Bluesky.API.App.Bsky.Contact.Request.ImportContacts(token: token, contacts: contacts))
                }
                public func removeData(_ request: JSON) async throws(Bluesky.Failure) -> JSON { try await self.contract.app.bsky.contact.removeData(request) }
                public func sendNotification(from: String, to: String) async throws(Bluesky.Failure) -> JSON {
                    try await self.contract.app.bsky.contact.sendNotification(Bluesky.API.App.Bsky.Contact.Request.SendNotification(from: from, to: to))
                }
                public func startPhoneVerification(phone: String) async throws(Bluesky.Failure) -> JSON {
                    try await self.contract.app.bsky.contact.startPhoneVerification(Bluesky.API.App.Bsky.Contact.Request.StartPhoneVerification(phone: phone))
                }
                public func verifyPhone(phone: String, code: String) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Contact.Reply.VerifyPhone {
                    try await self.contract.app.bsky.contact.verifyPhone(Bluesky.API.App.Bsky.Contact.Request.VerifyPhone(phone: phone, code: code))
                }
            }

            public struct Draft: Sendable {
                let contract: Bluesky.API
                public func createDraft(draft: Bluesky.AppBskyDraftDefsDraft) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Draft.Reply.CreateDraft {
                    try await self.contract.app.bsky.draft.createDraft(Bluesky.API.App.Bsky.Draft.Request.CreateDraft(draft: draft))
                }
                public func deleteDraft(id: String) async throws(Bluesky.Failure) { try await self.contract.app.bsky.draft.deleteDraft(Bluesky.API.App.Bsky.Draft.Request.DeleteDraft(id: id)) }
                public func getDrafts(limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Draft.Reply.GetDrafts {
                    try await self.contract.app.bsky.draft.getDrafts(Bluesky.API.App.Bsky.Draft.Request.GetDraftsQuery(limit: limit, cursor: cursor))
                }
                public func updateDraft(draft: Bluesky.AppBskyDraftDefsDraftWithId) async throws(Bluesky.Failure) {
                    try await self.contract.app.bsky.draft.updateDraft(Bluesky.API.App.Bsky.Draft.Request.UpdateDraft(draft: draft))
                }
            }

            public struct Embed: Sendable {
                let contract: Bluesky.API
                public func getEmbedExternalView(
                    url: String,
                    canonicalUri: String? = nil,
                    uris: [String]? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.EmbedValue.Reply.GetEmbedExternalView {
                    try await self.contract.app.bsky.embedValue.getEmbedExternalView(
                        Bluesky.API.App.Bsky.EmbedValue.Request.GetEmbedExternalViewQuery(url: url, canonicalUri: canonicalUri, uris: uris)
                    )
                }
            }

            public struct Feed: Sendable {
                let contract: Bluesky.API
                public func describeFeedGenerator() async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Feed.Reply.DescribeFeedGenerator {
                    try await self.contract.app.bsky.feed.describeFeedGenerator()
                }
                public func getActorFeeds(actor: String, limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Feed.Reply.GetActorFeeds {
                    try await self.contract.app.bsky.feed.getActorFeeds(Bluesky.API.App.Bsky.Feed.Request.GetActorFeedsQuery(actor: actor, limit: limit, cursor: cursor))
                }
                public func getActorLikes(actor: String, limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Feed.Reply.GetActorLikes {
                    try await self.contract.app.bsky.feed.getActorLikes(Bluesky.API.App.Bsky.Feed.Request.GetActorLikesQuery(actor: actor, limit: limit, cursor: cursor))
                }
                public func getAuthorFeed(
                    actor: String,
                    limit: Int64? = nil,
                    cursor: String? = nil,
                    filter: String? = nil,
                    includePins: Bool? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Feed.Reply.GetAuthorFeed {
                    try await self.contract.app.bsky.feed.getAuthorFeed(
                        Bluesky.API.App.Bsky.Feed.Request.GetAuthorFeedQuery(actor: actor, limit: limit, cursor: cursor, filter: filter, includePins: includePins)
                    )
                }
                public func getFeed(feed: String, limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Feed.Reply.GetFeed {
                    try await self.contract.app.bsky.feed.getFeed(Bluesky.API.App.Bsky.Feed.Request.GetFeedQuery(feed: feed, limit: limit, cursor: cursor))
                }
                public func getFeedGenerator(feed: String) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Feed.Reply.GetFeedGenerator {
                    try await self.contract.app.bsky.feed.getFeedGenerator(Bluesky.API.App.Bsky.Feed.Request.GetFeedGeneratorQuery(feed: feed))
                }
                public func getFeedGenerators(feeds: [String]) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Feed.Reply.GetFeedGenerators {
                    try await self.contract.app.bsky.feed.getFeedGenerators(Bluesky.API.App.Bsky.Feed.Request.GetFeedGeneratorsQuery(feeds: feeds))
                }
                public func getFeedSkeleton(feed: String, limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Feed.Reply.GetFeedSkeleton {
                    try await self.contract.app.bsky.feed.getFeedSkeleton(Bluesky.API.App.Bsky.Feed.Request.GetFeedSkeletonQuery(feed: feed, limit: limit, cursor: cursor))
                }
                public func getLikes(uri: String, cid: String? = nil, limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Feed.Reply.GetLikes {
                    try await self.contract.app.bsky.feed.getLikes(Bluesky.API.App.Bsky.Feed.Request.GetLikesQuery(uri: uri, cid: cid, limit: limit, cursor: cursor))
                }
                public func getListFeed(list: String, limit: Int64? = nil, cursor: String? = nil, since: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Feed.Reply.GetListFeed {
                    try await self.contract.app.bsky.feed.getListFeed(Bluesky.API.App.Bsky.Feed.Request.GetListFeedQuery(list: list, limit: limit, cursor: cursor, since: since))
                }
                public func getPostThread(uri: String, depth: Int64? = nil, parentHeight: Int64? = nil) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Feed.Reply.GetPostThread {
                    try await self.contract.app.bsky.feed.getPostThread(Bluesky.API.App.Bsky.Feed.Request.GetPostThreadQuery(uri: uri, depth: depth, parentHeight: parentHeight))
                }
                public func getPostVersions(uri: String) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Feed.Reply.GetPostVersions {
                    try await self.contract.app.bsky.feed.getPostVersions(Bluesky.API.App.Bsky.Feed.Request.GetPostVersionsQuery(uri: uri))
                }
                public func getPosts(uris: [String]) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Feed.Reply.GetPosts {
                    try await self.contract.app.bsky.feed.getPosts(Bluesky.API.App.Bsky.Feed.Request.GetPostsQuery(uris: uris))
                }
                public func getQuotes(
                    uri: String,
                    cid: String? = nil,
                    limit: Int64? = nil,
                    cursor: String? = nil,
                    sort: String? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Feed.Reply.GetQuotes {
                    try await self.contract.app.bsky.feed.getQuotes(Bluesky.API.App.Bsky.Feed.Request.GetQuotesQuery(uri: uri, cid: cid, limit: limit, cursor: cursor, sort: sort))
                }
                public func getRepostedBy(uri: String, cid: String? = nil, limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Feed.Reply.GetRepostedBy {
                    try await self.contract.app.bsky.feed.getRepostedBy(Bluesky.API.App.Bsky.Feed.Request.GetRepostedByQuery(uri: uri, cid: cid, limit: limit, cursor: cursor))
                }
                public func getSuggestedFeeds(limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Feed.Reply.GetSuggestedFeeds {
                    try await self.contract.app.bsky.feed.getSuggestedFeeds(Bluesky.API.App.Bsky.Feed.Request.GetSuggestedFeedsQuery(limit: limit, cursor: cursor))
                }
                public func getTimeline(
                    algorithm: String? = nil,
                    limit: Int64? = nil,
                    cursor: String? = nil,
                    since: String? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Feed.Reply.GetTimeline {
                    try await self.contract.app.bsky.feed.getTimeline(Bluesky.API.App.Bsky.Feed.Request.GetTimelineQuery(algorithm: algorithm, limit: limit, cursor: cursor, since: since))
                }
                public func searchPosts(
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
                    limit: Int64? = nil,
                    cursor: String? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Feed.Reply.SearchPosts {
                    try await self.contract.app.bsky.feed.searchPosts(
                        Bluesky.API.App.Bsky.Feed.Request.SearchPostsQuery(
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
                    authors: [String]? = nil,
                    mentions: [String]? = nil,
                    domains: [String]? = nil,
                    urls: [String]? = nil,
                    embeddedAtUris: [String]? = nil,
                    hashtags: [String]? = nil,
                    topics: [String]? = nil,
                    excludeAuthors: [String]? = nil,
                    excludeMentions: [String]? = nil,
                    excludeDomains: [String]? = nil,
                    excludeUrls: [String]? = nil,
                    excludeEmbeddedAtUris: [String]? = nil,
                    excludeHashtags: [String]? = nil,
                    since: String? = nil,
                    until: String? = nil,
                    allTime: Bool? = nil,
                    languages: [String]? = nil,
                    excludeLanguages: [String]? = nil,
                    hasMedia: Bool? = nil,
                    hasVideo: Bool? = nil,
                    replyParentUri: String? = nil,
                    threadRootUri: String? = nil,
                    excludeReplies: Bool? = nil,
                    repliesOnly: Bool? = nil,
                    following: Bool? = nil,
                    queryLanguage: String? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Feed.Reply.SearchPostsV2 {
                    try await self.contract.app.bsky.feed.searchPostsV2(
                        Bluesky.API.App.Bsky.Feed.Request.SearchPostsV2Query(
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
                public func searchTopics(q: String? = nil, limit: Int64? = nil) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Feed.Reply.SearchTopics {
                    try await self.contract.app.bsky.feed.searchTopics(Bluesky.API.App.Bsky.Feed.Request.SearchTopicsQuery(q: q, limit: limit))
                }
                public func sendInteractions(interactions: [Bluesky.AppBskyFeedDefsInteraction], feed: String? = nil) async throws(Bluesky.Failure) -> JSON {
                    try await self.contract.app.bsky.feed.sendInteractions(Bluesky.API.App.Bsky.Feed.Request.SendInteractions(interactions: interactions, feed: feed))
                }
            }

            public struct Graph: Sendable {
                let contract: Bluesky.API
                public func getActorStarterPacks(actor: String, limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Graph.Reply.GetActorStarterPacks {
                    try await self.contract.app.bsky.graph.getActorStarterPacks(Bluesky.API.App.Bsky.Graph.Request.GetActorStarterPacksQuery(actor: actor, limit: limit, cursor: cursor))
                }
                public func getBlocks(limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Graph.Reply.GetBlocks {
                    try await self.contract.app.bsky.graph.getBlocks(Bluesky.API.App.Bsky.Graph.Request.GetBlocksQuery(limit: limit, cursor: cursor))
                }
                public func getFollowers(actor: String, limit: Int64? = nil, cursor: String? = nil, sort: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Graph.Reply.GetFollowers
                { try await self.contract.app.bsky.graph.getFollowers(Bluesky.API.App.Bsky.Graph.Request.GetFollowersQuery(actor: actor, limit: limit, cursor: cursor, sort: sort)) }
                public func getFollows(actor: String, limit: Int64? = nil, cursor: String? = nil, sort: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Graph.Reply.GetFollows {
                    try await self.contract.app.bsky.graph.getFollows(Bluesky.API.App.Bsky.Graph.Request.GetFollowsQuery(actor: actor, limit: limit, cursor: cursor, sort: sort))
                }
                public func getKnownFollowers(actor: String, limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Graph.Reply.GetKnownFollowers {
                    try await self.contract.app.bsky.graph.getKnownFollowers(Bluesky.API.App.Bsky.Graph.Request.GetKnownFollowersQuery(actor: actor, limit: limit, cursor: cursor))
                }
                public func getList(list: String, limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Graph.Reply.GetList {
                    try await self.contract.app.bsky.graph.getList(Bluesky.API.App.Bsky.Graph.Request.GetListQuery(list: list, limit: limit, cursor: cursor))
                }
                public func getListBlocks(limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Graph.Reply.GetListBlocks {
                    try await self.contract.app.bsky.graph.getListBlocks(Bluesky.API.App.Bsky.Graph.Request.GetListBlocksQuery(limit: limit, cursor: cursor))
                }
                public func getListMutes(limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Graph.Reply.GetListMutes {
                    try await self.contract.app.bsky.graph.getListMutes(Bluesky.API.App.Bsky.Graph.Request.GetListMutesQuery(limit: limit, cursor: cursor))
                }
                public func getLists(actor: String, limit: Int64? = nil, cursor: String? = nil, purposes: [String]? = nil) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Graph.Reply.GetLists {
                    try await self.contract.app.bsky.graph.getLists(Bluesky.API.App.Bsky.Graph.Request.GetListsQuery(actor: actor, limit: limit, cursor: cursor, purposes: purposes))
                }
                public func getListsWithMembership(
                    actor: String,
                    limit: Int64? = nil,
                    cursor: String? = nil,
                    purposes: [String]? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Graph.Reply.GetListsWithMembership {
                    try await self.contract.app.bsky.graph.getListsWithMembership(
                        Bluesky.API.App.Bsky.Graph.Request.GetListsWithMembershipQuery(actor: actor, limit: limit, cursor: cursor, purposes: purposes)
                    )
                }
                public func getMutes(limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Graph.Reply.GetMutes {
                    try await self.contract.app.bsky.graph.getMutes(Bluesky.API.App.Bsky.Graph.Request.GetMutesQuery(limit: limit, cursor: cursor))
                }
                public func getRelationships(actor: String, others: [String]? = nil) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Graph.Reply.GetRelationships {
                    try await self.contract.app.bsky.graph.getRelationships(Bluesky.API.App.Bsky.Graph.Request.GetRelationshipsQuery(actor: actor, others: others))
                }
                public func getStarterPack(starterPack: String) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Graph.Reply.GetStarterPack {
                    try await self.contract.app.bsky.graph.getStarterPack(Bluesky.API.App.Bsky.Graph.Request.GetStarterPackQuery(starterPack: starterPack))
                }
                public func getStarterPacks(uris: [String]) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Graph.Reply.GetStarterPacks {
                    try await self.contract.app.bsky.graph.getStarterPacks(Bluesky.API.App.Bsky.Graph.Request.GetStarterPacksQuery(uris: uris))
                }
                public func getStarterPacksWithMembership(
                    actor: String,
                    limit: Int64? = nil,
                    cursor: String? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Graph.Reply.GetStarterPacksWithMembership {
                    try await self.contract.app.bsky.graph.getStarterPacksWithMembership(
                        Bluesky.API.App.Bsky.Graph.Request.GetStarterPacksWithMembershipQuery(actor: actor, limit: limit, cursor: cursor)
                    )
                }
                public func getSuggestedFollowsByActor(actor: String) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Graph.Reply.GetSuggestedFollowsByActor {
                    try await self.contract.app.bsky.graph.getSuggestedFollowsByActor(Bluesky.API.App.Bsky.Graph.Request.GetSuggestedFollowsByActorQuery(actor: actor))
                }
                public func muteActor(actor: String, onlyReposts: Bool? = nil, onlyQuoteposts: Bool? = nil) async throws(Bluesky.Failure) {
                    try await self.contract.app.bsky.graph.muteActor(Bluesky.API.App.Bsky.Graph.Request.MuteActor(actor: actor, onlyReposts: onlyReposts, onlyQuoteposts: onlyQuoteposts))
                }
                public func muteActorList(list: String) async throws(Bluesky.Failure) {
                    try await self.contract.app.bsky.graph.muteActorList(Bluesky.API.App.Bsky.Graph.Request.MuteActorList(list: list))
                }
                public func muteThread(root: String) async throws(Bluesky.Failure) { try await self.contract.app.bsky.graph.muteThread(Bluesky.API.App.Bsky.Graph.Request.MuteThread(root: root)) }
                public func searchStarterPacks(q: String, limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Graph.Reply.SearchStarterPacks {
                    try await self.contract.app.bsky.graph.searchStarterPacks(Bluesky.API.App.Bsky.Graph.Request.SearchStarterPacksQuery(q: q, limit: limit, cursor: cursor))
                }
                public func searchStarterPacksV2(q: String, limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Graph.Reply.SearchStarterPacksV2 {
                    try await self.contract.app.bsky.graph.searchStarterPacksV2(Bluesky.API.App.Bsky.Graph.Request.SearchStarterPacksV2Query(q: q, limit: limit, cursor: cursor))
                }
                public func unmuteActor(actor: String) async throws(Bluesky.Failure) {
                    try await self.contract.app.bsky.graph.unmuteActor(Bluesky.API.App.Bsky.Graph.Request.UnmuteActor(actor: actor))
                }
                public func unmuteActorList(list: String) async throws(Bluesky.Failure) {
                    try await self.contract.app.bsky.graph.unmuteActorList(Bluesky.API.App.Bsky.Graph.Request.UnmuteActorList(list: list))
                }
                public func unmuteThread(root: String) async throws(Bluesky.Failure) {
                    try await self.contract.app.bsky.graph.unmuteThread(Bluesky.API.App.Bsky.Graph.Request.UnmuteThread(root: root))
                }
            }

            public struct Labeler: Sendable {
                let contract: Bluesky.API
                public func getServices(dids: [String], detailed: Bool? = nil) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Labeler.Reply.GetServices {
                    try await self.contract.app.bsky.labeler.getServices(Bluesky.API.App.Bsky.Labeler.Request.GetServicesQuery(dids: dids, detailed: detailed))
                }
            }

            public struct Notification: Sendable {
                let contract: Bluesky.API
                public func getGroupedNotifications(
                    feed: String? = nil,
                    limit: Int64? = nil,
                    cursor: String? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Notification.Reply.GetGroupedNotifications {
                    try await self.contract.app.bsky.notification.getGroupedNotifications(
                        Bluesky.API.App.Bsky.Notification.Request.GetGroupedNotificationsQuery(feed: feed, limit: limit, cursor: cursor)
                    )
                }
                public func getPreferences() async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Notification.Reply.GetPreferences { try await self.contract.app.bsky.notification.getPreferences() }
                public func getUnreadCount(priority: Bool? = nil, seenAt: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Notification.Reply.GetUnreadCount {
                    try await self.contract.app.bsky.notification.getUnreadCount(Bluesky.API.App.Bsky.Notification.Request.GetUnreadCountQuery(priority: priority, seenAt: seenAt))
                }
                public func listActivitySubscriptions(limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Notification.Reply.ListActivitySubscriptions {
                    try await self.contract.app.bsky.notification.listActivitySubscriptions(Bluesky.API.App.Bsky.Notification.Request.ListActivitySubscriptionsQuery(limit: limit, cursor: cursor))
                }
                public func listNotifications(
                    reasons: [String]? = nil,
                    limit: Int64? = nil,
                    priority: Bool? = nil,
                    cursor: String? = nil,
                    seenAt: String? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Notification.Reply.ListNotifications {
                    try await self.contract.app.bsky.notification.listNotifications(
                        Bluesky.API.App.Bsky.Notification.Request.ListNotificationsQuery(reasons: reasons, limit: limit, priority: priority, cursor: cursor, seenAt: seenAt)
                    )
                }
                public func putActivitySubscription(
                    subject: String,
                    activitySubscription: Bluesky.AppBskyNotificationDefsActivitySubscription
                ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Notification.Reply.PutActivitySubscription {
                    try await self.contract.app.bsky.notification.putActivitySubscription(
                        Bluesky.API.App.Bsky.Notification.Request.PutActivitySubscription(subject: subject, activitySubscription: activitySubscription)
                    )
                }
                public func putPreferences(priority: Bool) async throws(Bluesky.Failure) {
                    try await self.contract.app.bsky.notification.putPreferences(Bluesky.API.App.Bsky.Notification.Request.PutPreferences(priority: priority))
                }
                public func putPreferencesV2(
                    chat: Bluesky.AppBskyNotificationDefsChatPreference? = nil,
                    follow: Bluesky.AppBskyNotificationDefsFilterablePreference? = nil,
                    like: Bluesky.AppBskyNotificationDefsFilterablePreference? = nil,
                    likeViaRepost: Bluesky.AppBskyNotificationDefsFilterablePreference? = nil,
                    mention: Bluesky.AppBskyNotificationDefsFilterablePreference? = nil,
                    quote: Bluesky.AppBskyNotificationDefsFilterablePreference? = nil,
                    reply: Bluesky.AppBskyNotificationDefsFilterablePreference? = nil,
                    repost: Bluesky.AppBskyNotificationDefsFilterablePreference? = nil,
                    repostViaRepost: Bluesky.AppBskyNotificationDefsFilterablePreference? = nil,
                    starterpackJoined: Bluesky.AppBskyNotificationDefsPreference? = nil,
                    subscribedPost: Bluesky.AppBskyNotificationDefsPreference? = nil,
                    unverified: Bluesky.AppBskyNotificationDefsPreference? = nil,
                    verified: Bluesky.AppBskyNotificationDefsPreference? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Notification.Reply.PutPreferencesV2 {
                    try await self.contract.app.bsky.notification.putPreferencesV2(
                        Bluesky.API.App.Bsky.Notification.Request.PutPreferencesV2(
                            chat: chat,
                            follow: follow,
                            like: like,
                            likeViaRepost: likeViaRepost,
                            mention: mention,
                            quote: quote,
                            reply: reply,
                            repost: repost,
                            repostViaRepost: repostViaRepost,
                            starterpackJoined: starterpackJoined,
                            subscribedPost: subscribedPost,
                            unverified: unverified,
                            verified: verified
                        )
                    )
                }
                public func registerPush(
                    serviceDid: String,
                    token: String,
                    platform: Bluesky.API.App.Bsky.Notification.Request.RegisterPush.Platform,
                    appId: String,
                    ageRestricted: Bool? = nil
                ) async throws(Bluesky.Failure) {
                    try await self.contract.app.bsky.notification.registerPush(
                        Bluesky.API.App.Bsky.Notification.Request.RegisterPush(serviceDid: serviceDid, token: token, platform: platform, appId: appId, ageRestricted: ageRestricted)
                    )
                }
                public func unregisterPush(serviceDid: String, token: String, platform: Bluesky.API.App.Bsky.Notification.Request.UnregisterPush.Platform, appId: String) async throws(Bluesky.Failure)
                {
                    try await self.contract.app.bsky.notification.unregisterPush(
                        Bluesky.API.App.Bsky.Notification.Request.UnregisterPush(serviceDid: serviceDid, token: token, platform: platform, appId: appId)
                    )
                }
                public func updateSeen(seenAt: String) async throws(Bluesky.Failure) {
                    try await self.contract.app.bsky.notification.updateSeen(Bluesky.API.App.Bsky.Notification.Request.UpdateSeen(seenAt: seenAt))
                }
            }

            public struct Unspecced: Sendable {
                let contract: Bluesky.API
                public func getAgeAssuranceState() async throws(Bluesky.Failure) -> Bluesky.AppBskyUnspeccedDefsAgeAssuranceState { try await self.contract.app.bsky.unspecced.getAgeAssuranceState() }
                public func getAtmosphereActivityRecommendations(
                    viewer: String? = nil,
                    limit: Int64? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetAtmosphereActivityRecommendations {
                    try await self.contract.app.bsky.unspecced.getAtmosphereActivityRecommendations(
                        Bluesky.API.App.Bsky.Unspecced.Request.GetAtmosphereActivityRecommendationsQuery(viewer: viewer, limit: limit)
                    )
                }
                public func getAtmosphereApps(category: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetAtmosphereApps {
                    try await self.contract.app.bsky.unspecced.getAtmosphereApps(Bluesky.API.App.Bsky.Unspecced.Request.GetAtmosphereAppsQuery(category: category))
                }
                public func getAtmosphereExploreArticleRecommendations(
                    viewer: String? = nil,
                    limit: Int64? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetAtmosphereExploreArticleRecommendations {
                    try await self.contract.app.bsky.unspecced.getAtmosphereExploreArticleRecommendations(
                        Bluesky.API.App.Bsky.Unspecced.Request.GetAtmosphereExploreArticleRecommendationsQuery(viewer: viewer, limit: limit)
                    )
                }
                public func getAtmosphereExploreGalleryRecommendations(
                    viewer: String? = nil,
                    limit: Int64? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetAtmosphereExploreGalleryRecommendations {
                    try await self.contract.app.bsky.unspecced.getAtmosphereExploreGalleryRecommendations(
                        Bluesky.API.App.Bsky.Unspecced.Request.GetAtmosphereExploreGalleryRecommendationsQuery(viewer: viewer, limit: limit)
                    )
                }
                public func getAtmosphereExplorePublicationRecommendations(
                    viewer: String? = nil,
                    limit: Int64? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetAtmosphereExplorePublicationRecommendations {
                    try await self.contract.app.bsky.unspecced.getAtmosphereExplorePublicationRecommendations(
                        Bluesky.API.App.Bsky.Unspecced.Request.GetAtmosphereExplorePublicationRecommendationsQuery(viewer: viewer, limit: limit)
                    )
                }
                public func getAtmosphereExploreTab(langs: [String]? = nil) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetAtmosphereExploreTab {
                    try await self.contract.app.bsky.unspecced.getAtmosphereExploreTab(Bluesky.API.App.Bsky.Unspecced.Request.GetAtmosphereExploreTabQuery(langs: langs))
                }
                public func getAtmosphereRecommendations(
                    kind: String,
                    limit: Int64? = nil,
                    langs: [String]? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetAtmosphereRecommendations {
                    try await self.contract.app.bsky.unspecced.getAtmosphereRecommendations(
                        Bluesky.API.App.Bsky.Unspecced.Request.GetAtmosphereRecommendationsQuery(kind: kind, limit: limit, langs: langs)
                    )
                }
                public func getAtmosphereRecommendedActivity(
                    limit: Int64? = nil,
                    langs: [String]? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetAtmosphereRecommendedActivity {
                    try await self.contract.app.bsky.unspecced.getAtmosphereRecommendedActivity(
                        Bluesky.API.App.Bsky.Unspecced.Request.GetAtmosphereRecommendedActivityQuery(limit: limit, langs: langs)
                    )
                }
                public func getAtmosphereRecordView(uri: String, cid: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetAtmosphereRecordView {
                    try await self.contract.app.bsky.unspecced.getAtmosphereRecordView(Bluesky.API.App.Bsky.Unspecced.Request.GetAtmosphereRecordViewQuery(uri: uri, cid: cid))
                }
                public func getAtmosphereRecordViews(
                    records: [Bluesky.AppBskyUnspeccedGetAtmosphereRecordViewsRecordRef]
                ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetAtmosphereRecordViews {
                    try await self.contract.app.bsky.unspecced.getAtmosphereRecordViews(Bluesky.API.App.Bsky.Unspecced.Request.GetAtmosphereRecordViews(records: records))
                }
                public func getAtmosphereTimelineV2(cursor: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetAtmosphereTimelineV2 {
                    try await self.contract.app.bsky.unspecced.getAtmosphereTimelineV2(Bluesky.API.App.Bsky.Unspecced.Request.GetAtmosphereTimelineV2Query(cursor: cursor))
                }
                public func getConfig() async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetConfig { try await self.contract.app.bsky.unspecced.getConfig() }
                public func getOnboardingSuggestedStarterPacks(limit: Int64? = nil) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetOnboardingSuggestedStarterPacks {
                    try await self.contract.app.bsky.unspecced.getOnboardingSuggestedStarterPacks(Bluesky.API.App.Bsky.Unspecced.Request.GetOnboardingSuggestedStarterPacksQuery(limit: limit))
                }
                public func getOnboardingSuggestedStarterPacksSkeleton(
                    viewer: String? = nil,
                    limit: Int64? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetOnboardingSuggestedStarterPacksSkeleton {
                    try await self.contract.app.bsky.unspecced.getOnboardingSuggestedStarterPacksSkeleton(
                        Bluesky.API.App.Bsky.Unspecced.Request.GetOnboardingSuggestedStarterPacksSkeletonQuery(viewer: viewer, limit: limit)
                    )
                }
                public func getOnboardingSuggestedUsersSkeleton(
                    viewer: String? = nil,
                    category: String? = nil,
                    limit: Int64? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetOnboardingSuggestedUsersSkeleton {
                    try await self.contract.app.bsky.unspecced.getOnboardingSuggestedUsersSkeleton(
                        Bluesky.API.App.Bsky.Unspecced.Request.GetOnboardingSuggestedUsersSkeletonQuery(viewer: viewer, category: category, limit: limit)
                    )
                }
                public func getPopularFeedGenerators(
                    limit: Int64? = nil,
                    cursor: String? = nil,
                    query: String? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetPopularFeedGenerators {
                    try await self.contract.app.bsky.unspecced.getPopularFeedGenerators(
                        Bluesky.API.App.Bsky.Unspecced.Request.GetPopularFeedGeneratorsQuery(limit: limit, cursor: cursor, query: query)
                    )
                }
                public func getPostThreadOtherV2(anchor: String) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetPostThreadOtherV2 {
                    try await self.contract.app.bsky.unspecced.getPostThreadOtherV2(Bluesky.API.App.Bsky.Unspecced.Request.GetPostThreadOtherV2Query(anchor: anchor))
                }
                public func getPostThreadV2(
                    anchor: String,
                    above: Bool? = nil,
                    below: Int64? = nil,
                    branchingFactor: Int64? = nil,
                    sort: String? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetPostThreadV2 {
                    try await self.contract.app.bsky.unspecced.getPostThreadV2(
                        Bluesky.API.App.Bsky.Unspecced.Request.GetPostThreadV2Query(anchor: anchor, above: above, below: below, branchingFactor: branchingFactor, sort: sort)
                    )
                }
                public func getSuggestedFeeds(limit: Int64? = nil) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetSuggestedFeeds {
                    try await self.contract.app.bsky.unspecced.getSuggestedFeeds(Bluesky.API.App.Bsky.Unspecced.Request.GetSuggestedFeedsQuery(limit: limit))
                }
                public func getSuggestedFeedsSkeleton(viewer: String? = nil, limit: Int64? = nil) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetSuggestedFeedsSkeleton {
                    try await self.contract.app.bsky.unspecced.getSuggestedFeedsSkeleton(Bluesky.API.App.Bsky.Unspecced.Request.GetSuggestedFeedsSkeletonQuery(viewer: viewer, limit: limit))
                }
                public func getSuggestedOnboardingUsers(category: String? = nil, limit: Int64? = nil) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetSuggestedOnboardingUsers
                { try await self.contract.app.bsky.unspecced.getSuggestedOnboardingUsers(Bluesky.API.App.Bsky.Unspecced.Request.GetSuggestedOnboardingUsersQuery(category: category, limit: limit)) }
                public func getSuggestedStarterPacks(limit: Int64? = nil) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetSuggestedStarterPacks {
                    try await self.contract.app.bsky.unspecced.getSuggestedStarterPacks(Bluesky.API.App.Bsky.Unspecced.Request.GetSuggestedStarterPacksQuery(limit: limit))
                }
                public func getSuggestedStarterPacksSkeleton(
                    viewer: String? = nil,
                    limit: Int64? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetSuggestedStarterPacksSkeleton {
                    try await self.contract.app.bsky.unspecced.getSuggestedStarterPacksSkeleton(
                        Bluesky.API.App.Bsky.Unspecced.Request.GetSuggestedStarterPacksSkeletonQuery(viewer: viewer, limit: limit)
                    )
                }
                public func getSuggestedUsers(category: String? = nil, limit: Int64? = nil) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetSuggestedUsers {
                    try await self.contract.app.bsky.unspecced.getSuggestedUsers(Bluesky.API.App.Bsky.Unspecced.Request.GetSuggestedUsersQuery(category: category, limit: limit))
                }
                public func getSuggestedUsersForDiscover(limit: Int64? = nil) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetSuggestedUsersForDiscover {
                    try await self.contract.app.bsky.unspecced.getSuggestedUsersForDiscover(Bluesky.API.App.Bsky.Unspecced.Request.GetSuggestedUsersForDiscoverQuery(limit: limit))
                }
                public func getSuggestedUsersForDiscoverSkeleton(
                    viewer: String? = nil,
                    limit: Int64? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetSuggestedUsersForDiscoverSkeleton {
                    try await self.contract.app.bsky.unspecced.getSuggestedUsersForDiscoverSkeleton(
                        Bluesky.API.App.Bsky.Unspecced.Request.GetSuggestedUsersForDiscoverSkeletonQuery(viewer: viewer, limit: limit)
                    )
                }
                public func getSuggestedUsersForExplore(category: String? = nil, limit: Int64? = nil) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetSuggestedUsersForExplore
                { try await self.contract.app.bsky.unspecced.getSuggestedUsersForExplore(Bluesky.API.App.Bsky.Unspecced.Request.GetSuggestedUsersForExploreQuery(category: category, limit: limit)) }
                public func getSuggestedUsersForExploreSkeleton(
                    viewer: String? = nil,
                    category: String? = nil,
                    limit: Int64? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetSuggestedUsersForExploreSkeleton {
                    try await self.contract.app.bsky.unspecced.getSuggestedUsersForExploreSkeleton(
                        Bluesky.API.App.Bsky.Unspecced.Request.GetSuggestedUsersForExploreSkeletonQuery(viewer: viewer, category: category, limit: limit)
                    )
                }
                public func getSuggestedUsersForSeeMore(category: String? = nil, limit: Int64? = nil) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetSuggestedUsersForSeeMore
                { try await self.contract.app.bsky.unspecced.getSuggestedUsersForSeeMore(Bluesky.API.App.Bsky.Unspecced.Request.GetSuggestedUsersForSeeMoreQuery(category: category, limit: limit)) }
                public func getSuggestedUsersForSeeMoreSkeleton(
                    viewer: String? = nil,
                    category: String? = nil,
                    limit: Int64? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetSuggestedUsersForSeeMoreSkeleton {
                    try await self.contract.app.bsky.unspecced.getSuggestedUsersForSeeMoreSkeleton(
                        Bluesky.API.App.Bsky.Unspecced.Request.GetSuggestedUsersForSeeMoreSkeletonQuery(viewer: viewer, category: category, limit: limit)
                    )
                }
                public func getSuggestedUsersSkeleton(
                    viewer: String? = nil,
                    category: String? = nil,
                    limit: Int64? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetSuggestedUsersSkeleton {
                    try await self.contract.app.bsky.unspecced.getSuggestedUsersSkeleton(
                        Bluesky.API.App.Bsky.Unspecced.Request.GetSuggestedUsersSkeletonQuery(viewer: viewer, category: category, limit: limit)
                    )
                }
                public func getSuggestionsSkeleton(
                    viewer: String? = nil,
                    limit: Int64? = nil,
                    cursor: String? = nil,
                    relativeToDid: String? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetSuggestionsSkeleton {
                    try await self.contract.app.bsky.unspecced.getSuggestionsSkeleton(
                        Bluesky.API.App.Bsky.Unspecced.Request.GetSuggestionsSkeletonQuery(viewer: viewer, limit: limit, cursor: cursor, relativeToDid: relativeToDid)
                    )
                }
                public func getTaggedSuggestions() async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetTaggedSuggestions {
                    try await self.contract.app.bsky.unspecced.getTaggedSuggestions()
                }
                public func getTrendingTopics(viewer: String? = nil, limit: Int64? = nil) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetTrendingTopics {
                    try await self.contract.app.bsky.unspecced.getTrendingTopics(Bluesky.API.App.Bsky.Unspecced.Request.GetTrendingTopicsQuery(viewer: viewer, limit: limit))
                }
                public func getTrends(limit: Int64? = nil) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetTrends {
                    try await self.contract.app.bsky.unspecced.getTrends(Bluesky.API.App.Bsky.Unspecced.Request.GetTrendsQuery(limit: limit))
                }
                public func getTrendsSkeleton(viewer: String? = nil, limit: Int64? = nil) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.GetTrendsSkeleton {
                    try await self.contract.app.bsky.unspecced.getTrendsSkeleton(Bluesky.API.App.Bsky.Unspecced.Request.GetTrendsSkeletonQuery(viewer: viewer, limit: limit))
                }
                public func initAgeAssurance(email: String, language: String, countryCode: String) async throws(Bluesky.Failure) -> Bluesky.AppBskyUnspeccedDefsAgeAssuranceState {
                    try await self.contract.app.bsky.unspecced.initAgeAssurance(Bluesky.API.App.Bsky.Unspecced.Request.InitAgeAssurance(email: email, language: language, countryCode: countryCode))
                }
                public func searchActorsSkeleton(
                    q: String,
                    viewer: String? = nil,
                    typeahead: Bool? = nil,
                    limit: Int64? = nil,
                    cursor: String? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.SearchActorsSkeleton {
                    try await self.contract.app.bsky.unspecced.searchActorsSkeleton(
                        Bluesky.API.App.Bsky.Unspecced.Request.SearchActorsSkeletonQuery(q: q, viewer: viewer, typeahead: typeahead, limit: limit, cursor: cursor)
                    )
                }
                public func searchPostsSkeleton(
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
                ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.SearchPostsSkeleton {
                    try await self.contract.app.bsky.unspecced.searchPostsSkeleton(
                        Bluesky.API.App.Bsky.Unspecced.Request.SearchPostsSkeletonQuery(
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
                    viewer: String? = nil,
                    limit: Int64? = nil,
                    cursor: String? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Unspecced.Reply.SearchStarterPacksSkeleton {
                    try await self.contract.app.bsky.unspecced.searchStarterPacksSkeleton(
                        Bluesky.API.App.Bsky.Unspecced.Request.SearchStarterPacksSkeletonQuery(q: q, viewer: viewer, limit: limit, cursor: cursor)
                    )
                }
            }

            public struct Video: Sendable {
                let contract: Bluesky.API
                public func abortUpload(jobId: String) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Video.Reply.AbortUpload {
                    try await self.contract.app.bsky.video.abortUpload(Bluesky.API.App.Bsky.Video.Request.AbortUpload(jobId: jobId))
                }
                public func finishUpload(jobId: String) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Video.Reply.FinishUpload {
                    try await self.contract.app.bsky.video.finishUpload(Bluesky.API.App.Bsky.Video.Request.FinishUpload(jobId: jobId))
                }
                public func getJobStatus(jobId: String) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Video.Reply.GetJobStatus {
                    try await self.contract.app.bsky.video.getJobStatus(Bluesky.API.App.Bsky.Video.Request.GetJobStatusQuery(jobId: jobId))
                }
                public func getUploadLimits() async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Video.Reply.GetUploadLimits { try await self.contract.app.bsky.video.getUploadLimits() }
                public func getUploadStatus(jobId: String) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Video.Reply.GetUploadStatus {
                    try await self.contract.app.bsky.video.getUploadStatus(Bluesky.API.App.Bsky.Video.Request.GetUploadStatusQuery(jobId: jobId))
                }
                public func startUpload(
                    sizeBytes: Int64,
                    mimeType: String,
                    name: String? = nil,
                    durationMs: Int64? = nil,
                    width: Int64? = nil,
                    height: Int64? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Video.Reply.StartUpload {
                    try await self.contract.app.bsky.video.startUpload(
                        Bluesky.API.App.Bsky.Video.Request.StartUpload(sizeBytes: sizeBytes, mimeType: mimeType, name: name, durationMs: durationMs, width: width, height: height)
                    )
                }
                public func uploadPart(_ query: Bluesky.API.App.Bsky.Video.Request.UploadPartQuery, _ request: [Byte]) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Video.Reply.UploadPart {
                    try await self.contract.app.bsky.video.uploadPart(query, request)
                }
                public func uploadVideo(_ query: Bluesky.API.App.Bsky.Video.Request.UploadVideoQuery, _ request: [Byte]) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Video.Reply.UploadVideo {
                    try await self.contract.app.bsky.video.uploadVideo(query, request)
                }
            }
        }
    }
}
