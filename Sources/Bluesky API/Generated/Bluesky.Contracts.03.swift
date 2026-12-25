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
    public struct Bookmark: Bookmark.Interface, Sendable {
        public protocol Interface {
            func createBookmark(_ request: Bluesky.API.App.Bsky.Bookmark.Request.CreateBookmark) async throws(Bluesky.Failure)
            func deleteBookmark(_ request: Bluesky.API.App.Bsky.Bookmark.Request.DeleteBookmark) async throws(Bluesky.Failure)
            func getBookmarks(_ query: Bluesky.API.App.Bsky.Bookmark.Request.GetBookmarksQuery) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Bookmark.Reply.GetBookmarks
        }
    }
}

extension Bluesky.API.App.Bsky.Bookmark: HTTP.Interface {}

extension Bluesky.API.App.Bsky.Bookmark.CreateBookmark: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/app.bsky.bookmark.createBookmark"
        HTTP.Body.json(Bluesky.API.App.Bsky.Bookmark.Request.CreateBookmark.self)
    }
}

extension Bluesky.API.App.Bsky.Bookmark.DeleteBookmark: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/app.bsky.bookmark.deleteBookmark"
        HTTP.Body.json(Bluesky.API.App.Bsky.Bookmark.Request.DeleteBookmark.self)
    }
}

extension Bluesky.API.App.Bsky.Bookmark.GetBookmarks: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.bookmark.getBookmarks"
        HTTP.Query.form(Bluesky.API.App.Bsky.Bookmark.Request.GetBookmarksQuery.self)
    }
}

extension Bluesky.API.App.Bsky.Bookmark {
    public enum Request {}
}

extension Bluesky.API.App.Bsky.Bookmark.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBookmark: Hashable, Sendable, JSON.Coded {
        public var uri: String
        public var cid: String

        public init(uri: String, cid: String) {
            self.uri = uri
            self.cid = cid
        }
    }
}

extension Bluesky.API.App.Bsky.Bookmark.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteBookmark: Hashable, Sendable, JSON.Coded {
        public var uri: String

        public init(uri: String) {
            self.uri = uri
        }
    }
}

extension Bluesky.API.App.Bsky.Bookmark.Request {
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

extension Bluesky.API.App.Bsky.Bookmark {
    public enum Reply {}
}

extension Bluesky.API.App.Bsky.Bookmark.Reply {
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
