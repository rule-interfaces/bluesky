public import Bluesky
public import Bluesky_API_Contracts_1
public import Bluesky_AT_Protocol
public import Bluesky_Types
public import Coder

extension Bluesky.Path.App.Bsky {
    public struct Bookmark: Sendable {
        package let contract: BlueskyContracts.API
    }
}

extension Bluesky.Path.App.Bsky {
    public var bookmark: Bluesky.Path.App.Bsky.Bookmark { .init(contract: contract) }
}

extension Bluesky.Path.App.Bsky.Bookmark {
    public func createBookmark(uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>, cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>) async throws(Bluesky.Failure) {
        try await self.contract.app.bsky.bookmark.createBookmark(BlueskyContracts1.App.Bsky.Bookmark.Request.CreateBookmark(uri: uri, cid: cid))
    }

    public func deleteBookmark(uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>) async throws(Bluesky.Failure) {
        try await self.contract.app.bsky.bookmark.deleteBookmark(BlueskyContracts1.App.Bsky.Bookmark.Request.DeleteBookmark(uri: uri))
    }

    public func getBookmarks(limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Bookmark.Reply.GetBookmarks {
        try await self.contract.app.bsky.bookmark.getBookmarks(BlueskyContracts1.App.Bsky.Bookmark.Request.GetBookmarksQuery(limit: limit, cursor: cursor))
    }
}
