public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_Form
import Bluesky_AT_Protocol_JSON
public import Bluesky_Types
public import Coder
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

extension BlueskyContracts1.App.Bsky {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bookmark: Bookmark.Interface, Sendable {
        public protocol Interface {
            func createBookmark(_ request: BlueskyContracts1.App.Bsky.Bookmark.Request.CreateBookmark) async throws(Bluesky.Failure)
            func deleteBookmark(_ request: BlueskyContracts1.App.Bsky.Bookmark.Request.DeleteBookmark) async throws(Bluesky.Failure)
            func getBookmarks(_ query: BlueskyContracts1.App.Bsky.Bookmark.Request.GetBookmarksQuery) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Bookmark.Reply.GetBookmarks
        }
    }
}

extension BlueskyContracts1.App.Bsky.Bookmark: HTTP.Interface {}

extension BlueskyContracts1.App.Bsky.Bookmark.CreateBookmark: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/app.bsky.bookmark.createBookmark"
        HTTP.Body.json(BlueskyContracts1.App.Bsky.Bookmark.Request.CreateBookmark.self)
    }
}

extension BlueskyContracts1.App.Bsky.Bookmark.DeleteBookmark: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/app.bsky.bookmark.deleteBookmark"
        HTTP.Body.json(BlueskyContracts1.App.Bsky.Bookmark.Request.DeleteBookmark.self)
    }
}

extension BlueskyContracts1.App.Bsky.Bookmark.GetBookmarks: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.bookmark.getBookmarks"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Bookmark.Request.GetBookmarksQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Bookmark {
    public enum Request {}
}

extension BlueskyContracts1.App.Bsky.Bookmark.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBookmark: Hashable, Sendable, JSON.Coded {
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        public var cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>

        public init(uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>, cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>) {
            self.uri = uri
            self.cid = cid
        }
    }
}

extension BlueskyContracts1.App.Bsky.Bookmark.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteBookmark: Hashable, Sendable, JSON.Coded {
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>

        public init(uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>) {
            self.uri = uri
        }
    }
}

extension BlueskyContracts1.App.Bsky.Bookmark.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetBookmarksQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var cursor: String?

        public init(limit: Int64? = nil, cursor: String? = nil) {
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Bookmark {
    public enum Reply {}
}

extension BlueskyContracts1.App.Bsky.Bookmark.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetBookmarks: Hashable, Sendable, JSON.Coded {
        public var bookmarks: [Bluesky.AppBskyBookmarkDefsBookmarkView]
        public var cursor: String?

        public init(bookmarks: [Bluesky.AppBskyBookmarkDefsBookmarkView], cursor: String? = nil) {
            self.bookmarks = bookmarks
            self.cursor = cursor
        }
    }
}
