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
    public struct Draft: Draft.Interface, Sendable {
        public protocol Interface {
            func createDraft(_ request: BlueskyContracts1.App.Bsky.Draft.Request.CreateDraft) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Draft.Reply.CreateDraft
            func deleteDraft(_ request: BlueskyContracts1.App.Bsky.Draft.Request.DeleteDraft) async throws(Bluesky.Failure)
            func getDrafts(_ query: BlueskyContracts1.App.Bsky.Draft.Request.GetDraftsQuery) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Draft.Reply.GetDrafts
            func updateDraft(_ request: BlueskyContracts1.App.Bsky.Draft.Request.UpdateDraft) async throws(Bluesky.Failure)
        }
    }
}

extension BlueskyContracts1.App.Bsky.Draft: HTTP.Interface {}

extension BlueskyContracts1.App.Bsky.Draft.CreateDraft: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/app.bsky.draft.createDraft"
        HTTP.Body.json(BlueskyContracts1.App.Bsky.Draft.Request.CreateDraft.self)
    }
}

extension BlueskyContracts1.App.Bsky.Draft.DeleteDraft: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/app.bsky.draft.deleteDraft"
        HTTP.Body.json(BlueskyContracts1.App.Bsky.Draft.Request.DeleteDraft.self)
    }
}

extension BlueskyContracts1.App.Bsky.Draft.GetDrafts: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.draft.getDrafts"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Draft.Request.GetDraftsQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Draft.UpdateDraft: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/app.bsky.draft.updateDraft"
        HTTP.Body.json(BlueskyContracts1.App.Bsky.Draft.Request.UpdateDraft.self)
    }
}

extension BlueskyContracts1.App.Bsky.Draft {
    public enum Request {}
}

extension BlueskyContracts1.App.Bsky.Draft.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDraft: Hashable, Sendable, JSON.Coded {
        public var draft: Bluesky.AppBskyDraftDefsDraft

        public init(draft: Bluesky.AppBskyDraftDefsDraft) {
            self.draft = draft
        }
    }
}

extension BlueskyContracts1.App.Bsky.Draft.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteDraft: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<Bluesky.ATProtocol.TID>

        public init(id: Coder::Coder.Text<Bluesky.ATProtocol.TID>) {
            self.id = id
        }
    }
}

extension BlueskyContracts1.App.Bsky.Draft.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetDraftsQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var cursor: String?

        public init(limit: Int64? = nil, cursor: String? = nil) {
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Draft.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateDraft: Hashable, Sendable, JSON.Coded {
        public var draft: Bluesky.AppBskyDraftDefsDraftWithId

        public init(draft: Bluesky.AppBskyDraftDefsDraftWithId) {
            self.draft = draft
        }
    }
}

extension BlueskyContracts1.App.Bsky.Draft {
    public enum Reply {}
}

extension BlueskyContracts1.App.Bsky.Draft.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDraft: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<Bluesky.ATProtocol.TID>

        public init(id: Coder::Coder.Text<Bluesky.ATProtocol.TID>) {
            self.id = id
        }
    }
}

extension BlueskyContracts1.App.Bsky.Draft.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDrafts: Hashable, Sendable, JSON.Coded {
        public var drafts: [Bluesky.AppBskyDraftDefsDraftView]
        public var cursor: String?

        public init(drafts: [Bluesky.AppBskyDraftDefsDraftView], cursor: String? = nil) {
            self.drafts = drafts
            self.cursor = cursor
        }
    }
}
