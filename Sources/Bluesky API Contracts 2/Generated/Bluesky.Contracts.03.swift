public import Bluesky
public import Bluesky_Types
public import Bluesky_Types_1
public import Coder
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
public import W3C_DID
import W3C_DID_Form
import W3C_DID_JSON

extension BlueskyContracts2.Chat.Bsky {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Group: Group.Interface, Sendable {
        public protocol Interface {
            func addMembers(_ request: BlueskyContracts2.Chat.Bsky.Group.Request.AddMembers) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Group.Reply.AddMembers
            func approveJoinRequest(_ request: BlueskyContracts2.Chat.Bsky.Group.Request.ApproveJoinRequest) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Group.Reply.ApproveJoinRequest
            func createGroup(_ request: BlueskyContracts2.Chat.Bsky.Group.Request.CreateGroup) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Group.Reply.CreateGroup
            func createJoinLink(_ request: BlueskyContracts2.Chat.Bsky.Group.Request.CreateJoinLink) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Group.Reply.CreateJoinLink
            func disableJoinLink(_ request: BlueskyContracts2.Chat.Bsky.Group.Request.DisableJoinLink) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Group.Reply.DisableJoinLink
            func editGroup(_ request: BlueskyContracts2.Chat.Bsky.Group.Request.EditGroup) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Group.Reply.EditGroup
            func editJoinLink(_ request: BlueskyContracts2.Chat.Bsky.Group.Request.EditJoinLink) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Group.Reply.EditJoinLink
            func enableJoinLink(_ request: BlueskyContracts2.Chat.Bsky.Group.Request.EnableJoinLink) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Group.Reply.EnableJoinLink
            func getJoinLinkPreviews(
                _ query: BlueskyContracts2.Chat.Bsky.Group.Request.GetJoinLinkPreviewsQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Group.Reply.GetJoinLinkPreviews
            func listJoinRequests(_ query: BlueskyContracts2.Chat.Bsky.Group.Request.ListJoinRequestsQuery) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Group.Reply.ListJoinRequests
            func listMutualGroups(_ query: BlueskyContracts2.Chat.Bsky.Group.Request.ListMutualGroupsQuery) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Group.Reply.ListMutualGroups
            func rejectJoinRequest(_ request: BlueskyContracts2.Chat.Bsky.Group.Request.RejectJoinRequest) async throws(Bluesky.Failure) -> JSON
            func removeMembers(_ request: BlueskyContracts2.Chat.Bsky.Group.Request.RemoveMembers) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Group.Reply.RemoveMembers
            func requestJoin(_ request: BlueskyContracts2.Chat.Bsky.Group.Request.RequestJoin) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Group.Reply.RequestJoin
            func updateJoinRequestsRead(_ request: BlueskyContracts2.Chat.Bsky.Group.Request.UpdateJoinRequestsRead) async throws(Bluesky.Failure) -> JSON
            func withdrawJoinRequest(_ request: BlueskyContracts2.Chat.Bsky.Group.Request.WithdrawJoinRequest) async throws(Bluesky.Failure) -> JSON
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Group: HTTP.Interface {}

extension BlueskyContracts2.Chat.Bsky.Group.AddMembers: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/chat.bsky.group.addMembers"
        HTTP.Body.json(BlueskyContracts2.Chat.Bsky.Group.Request.AddMembers.self)
    }
}

extension BlueskyContracts2.Chat.Bsky.Group.ApproveJoinRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/chat.bsky.group.approveJoinRequest"
        HTTP.Body.json(BlueskyContracts2.Chat.Bsky.Group.Request.ApproveJoinRequest.self)
    }
}

extension BlueskyContracts2.Chat.Bsky.Group.CreateGroup: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/chat.bsky.group.createGroup"
        HTTP.Body.json(BlueskyContracts2.Chat.Bsky.Group.Request.CreateGroup.self)
    }
}

extension BlueskyContracts2.Chat.Bsky.Group.CreateJoinLink: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/chat.bsky.group.createJoinLink"
        HTTP.Body.json(BlueskyContracts2.Chat.Bsky.Group.Request.CreateJoinLink.self)
    }
}

extension BlueskyContracts2.Chat.Bsky.Group.DisableJoinLink: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/chat.bsky.group.disableJoinLink"
        HTTP.Body.json(BlueskyContracts2.Chat.Bsky.Group.Request.DisableJoinLink.self)
    }
}

extension BlueskyContracts2.Chat.Bsky.Group.EditGroup: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/chat.bsky.group.editGroup"
        HTTP.Body.json(BlueskyContracts2.Chat.Bsky.Group.Request.EditGroup.self)
    }
}

extension BlueskyContracts2.Chat.Bsky.Group.EditJoinLink: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/chat.bsky.group.editJoinLink"
        HTTP.Body.json(BlueskyContracts2.Chat.Bsky.Group.Request.EditJoinLink.self)
    }
}

extension BlueskyContracts2.Chat.Bsky.Group.EnableJoinLink: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/chat.bsky.group.enableJoinLink"
        HTTP.Body.json(BlueskyContracts2.Chat.Bsky.Group.Request.EnableJoinLink.self)
    }
}

extension BlueskyContracts2.Chat.Bsky.Group.GetJoinLinkPreviews: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/chat.bsky.group.getJoinLinkPreviews"
        HTTP.Query.form(BlueskyContracts2.Chat.Bsky.Group.Request.GetJoinLinkPreviewsQuery.self).atLeast(1, "codes") { $0.codes.count }
    }
}

extension BlueskyContracts2.Chat.Bsky.Group.ListJoinRequests: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/chat.bsky.group.listJoinRequests"
        HTTP.Query.form(BlueskyContracts2.Chat.Bsky.Group.Request.ListJoinRequestsQuery.self)
    }
}

extension BlueskyContracts2.Chat.Bsky.Group.ListMutualGroups: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/chat.bsky.group.listMutualGroups"
        HTTP.Query.form(BlueskyContracts2.Chat.Bsky.Group.Request.ListMutualGroupsQuery.self)
    }
}

extension BlueskyContracts2.Chat.Bsky.Group.RejectJoinRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/chat.bsky.group.rejectJoinRequest"
        HTTP.Body.json(BlueskyContracts2.Chat.Bsky.Group.Request.RejectJoinRequest.self)
    }
}

extension BlueskyContracts2.Chat.Bsky.Group.RemoveMembers: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/chat.bsky.group.removeMembers"
        HTTP.Body.json(BlueskyContracts2.Chat.Bsky.Group.Request.RemoveMembers.self)
    }
}

extension BlueskyContracts2.Chat.Bsky.Group.RequestJoin: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/chat.bsky.group.requestJoin"
        HTTP.Body.json(BlueskyContracts2.Chat.Bsky.Group.Request.RequestJoin.self)
    }
}

extension BlueskyContracts2.Chat.Bsky.Group.UpdateJoinRequestsRead: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/chat.bsky.group.updateJoinRequestsRead"
        HTTP.Body.json(BlueskyContracts2.Chat.Bsky.Group.Request.UpdateJoinRequestsRead.self)
    }
}

extension BlueskyContracts2.Chat.Bsky.Group.WithdrawJoinRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/chat.bsky.group.withdrawJoinRequest"
        HTTP.Body.json(BlueskyContracts2.Chat.Bsky.Group.Request.WithdrawJoinRequest.self)
    }
}

extension BlueskyContracts2.Chat.Bsky.Group {
    public enum Request {}
}

extension BlueskyContracts2.Chat.Bsky.Group.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddMembers: Hashable, Sendable, JSON.Coded {
        @Named("convoId")
        public var convoId: String
        public var members: [Coder::Coder.Text<W3C.DID>]

        public init(convoId: String, members: [Coder::Coder.Text<W3C.DID>]) {
            self.convoId = convoId
            self.members = members
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Group.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApproveJoinRequest: Hashable, Sendable, JSON.Coded {
        @Named("convoId")
        public var convoId: String
        public var member: Coder::Coder.Text<W3C.DID>

        public init(convoId: String, member: Coder::Coder.Text<W3C.DID>) {
            self.convoId = convoId
            self.member = member
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Group.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateGroup: Hashable, Sendable, JSON.Coded {
        public var members: [Coder::Coder.Text<W3C.DID>]
        public var name: String

        public init(members: [Coder::Coder.Text<W3C.DID>], name: String) {
            self.members = members
            self.name = name
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Group.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateJoinLink: Hashable, Sendable, JSON.Coded {
        @Named("convoId")
        public var convoId: String
        @Named("joinRule")
        public var joinRule: BlueskyContracts2.Chat.Bsky.Group.Request.CreateJoinLink.JoinRule
        @Named("requireApproval")
        public var requireApproval: Bool?

        public init(convoId: String, joinRule: BlueskyContracts2.Chat.Bsky.Group.Request.CreateJoinLink.JoinRule, requireApproval: Bool? = nil) {
            self.convoId = convoId
            self.joinRule = joinRule
            self.requireApproval = requireApproval
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Group.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisableJoinLink: Hashable, Sendable, JSON.Coded {
        @Named("convoId")
        public var convoId: String

        public init(convoId: String) {
            self.convoId = convoId
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Group.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EditGroup: Hashable, Sendable, JSON.Coded {
        @Named("convoId")
        public var convoId: String
        public var name: String

        public init(convoId: String, name: String) {
            self.convoId = convoId
            self.name = name
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Group.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EditJoinLink: Hashable, Sendable, JSON.Coded {
        @Named("convoId")
        public var convoId: String
        @Named("requireApproval")
        public var requireApproval: Bool?
        @Named("joinRule")
        public var joinRule: BlueskyContracts2.Chat.Bsky.Group.Request.EditJoinLink.JoinRule?

        public init(convoId: String, requireApproval: Bool? = nil, joinRule: BlueskyContracts2.Chat.Bsky.Group.Request.EditJoinLink.JoinRule? = nil) {
            self.convoId = convoId
            self.requireApproval = requireApproval
            self.joinRule = joinRule
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Group.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnableJoinLink: Hashable, Sendable, JSON.Coded {
        @Named("convoId")
        public var convoId: String

        public init(convoId: String) {
            self.convoId = convoId
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Group.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetJoinLinkPreviewsQuery: Hashable, Sendable, Form.Coded {
        public var codes: [String]

        public init(codes: [String]) {
            self.codes = codes
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Group.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListJoinRequestsQuery: Hashable, Sendable, Form.Coded {
        @Named("convoId")
        public var convoId: String
        public var limit: Int64?
        public var cursor: String?

        public init(convoId: String, limit: Int64? = nil, cursor: String? = nil) {
            self.convoId = convoId
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Group.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListMutualGroupsQuery: Hashable, Sendable, Form.Coded {
        public var subject: Coder::Coder.Text<W3C.DID>
        public var limit: Int64?
        public var cursor: String?

        public init(subject: Coder::Coder.Text<W3C.DID>, limit: Int64? = nil, cursor: String? = nil) {
            self.subject = subject
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Group.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RejectJoinRequest: Hashable, Sendable, JSON.Coded {
        @Named("convoId")
        public var convoId: String
        public var member: Coder::Coder.Text<W3C.DID>

        public init(convoId: String, member: Coder::Coder.Text<W3C.DID>) {
            self.convoId = convoId
            self.member = member
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Group.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveMembers: Hashable, Sendable, JSON.Coded {
        @Named("convoId")
        public var convoId: String
        public var members: [Coder::Coder.Text<W3C.DID>]

        public init(convoId: String, members: [Coder::Coder.Text<W3C.DID>]) {
            self.convoId = convoId
            self.members = members
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Group.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RequestJoin: Hashable, Sendable, JSON.Coded {
        public var code: String

        public init(code: String) {
            self.code = code
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Group.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateJoinRequestsRead: Hashable, Sendable, JSON.Coded {
        @Named("convoId")
        public var convoId: String

        public init(convoId: String) {
            self.convoId = convoId
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Group.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WithdrawJoinRequest: Hashable, Sendable, JSON.Coded {
        @Named("convoId")
        public var convoId: String

        public init(convoId: String) {
            self.convoId = convoId
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Group {
    public enum Reply {}
}

extension BlueskyContracts2.Chat.Bsky.Group.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddMembers: Hashable, Sendable, JSON.Coded {
        public var convo: Bluesky.ChatBskyConvoDefsConvoView
        @Named("addedMembers")
        public var addedMembers: [Bluesky.ChatBskyActorDefsProfileViewBasic]?

        public init(convo: Bluesky.ChatBskyConvoDefsConvoView, addedMembers: [Bluesky.ChatBskyActorDefsProfileViewBasic]? = nil) {
            self.convo = convo
            self.addedMembers = addedMembers
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Group.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApproveJoinRequest: Hashable, Sendable, JSON.Coded {
        public var convo: Bluesky.ChatBskyConvoDefsConvoView

        public init(convo: Bluesky.ChatBskyConvoDefsConvoView) {
            self.convo = convo
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Group.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateGroup: Hashable, Sendable, JSON.Coded {
        public var convo: Bluesky.ChatBskyConvoDefsConvoView

        public init(convo: Bluesky.ChatBskyConvoDefsConvoView) {
            self.convo = convo
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Group.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateJoinLink: Hashable, Sendable, JSON.Coded {
        @Named("joinLink")
        public var joinLink: Bluesky.ChatBskyGroupDefsJoinLinkView

        public init(joinLink: Bluesky.ChatBskyGroupDefsJoinLinkView) {
            self.joinLink = joinLink
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Group.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisableJoinLink: Hashable, Sendable, JSON.Coded {
        @Named("joinLink")
        public var joinLink: Bluesky.ChatBskyGroupDefsJoinLinkView

        public init(joinLink: Bluesky.ChatBskyGroupDefsJoinLinkView) {
            self.joinLink = joinLink
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Group.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EditGroup: Hashable, Sendable, JSON.Coded {
        public var convo: Bluesky.ChatBskyConvoDefsConvoView

        public init(convo: Bluesky.ChatBskyConvoDefsConvoView) {
            self.convo = convo
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Group.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EditJoinLink: Hashable, Sendable, JSON.Coded {
        @Named("joinLink")
        public var joinLink: Bluesky.ChatBskyGroupDefsJoinLinkView

        public init(joinLink: Bluesky.ChatBskyGroupDefsJoinLinkView) {
            self.joinLink = joinLink
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Group.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnableJoinLink: Hashable, Sendable, JSON.Coded {
        @Named("joinLink")
        public var joinLink: Bluesky.ChatBskyGroupDefsJoinLinkView

        public init(joinLink: Bluesky.ChatBskyGroupDefsJoinLinkView) {
            self.joinLink = joinLink
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Group.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetJoinLinkPreviews: Hashable, Sendable, JSON.Coded {
        @Named("joinLinkPreviews")
        public var joinLinkPreviews: [BlueskyContracts2.Chat.Bsky.Group.Reply.GetJoinLinkPreviews.JoinLinkPreviews]

        public init(joinLinkPreviews: [BlueskyContracts2.Chat.Bsky.Group.Reply.GetJoinLinkPreviews.JoinLinkPreviews]) {
            self.joinLinkPreviews = joinLinkPreviews
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Group.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListJoinRequests: Hashable, Sendable, JSON.Coded {
        public var requests: [Bluesky.ChatBskyGroupDefsJoinRequestView]
        public var cursor: String?

        public init(requests: [Bluesky.ChatBskyGroupDefsJoinRequestView], cursor: String? = nil) {
            self.requests = requests
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Group.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListMutualGroups: Hashable, Sendable, JSON.Coded {
        public var convos: [Bluesky.ChatBskyConvoDefsConvoView]
        public var cursor: String?

        public init(convos: [Bluesky.ChatBskyConvoDefsConvoView], cursor: String? = nil) {
            self.convos = convos
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Group.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveMembers: Hashable, Sendable, JSON.Coded {
        public var convo: Bluesky.ChatBskyConvoDefsConvoView

        public init(convo: Bluesky.ChatBskyConvoDefsConvoView) {
            self.convo = convo
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Group.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RequestJoin: Hashable, Sendable, JSON.Coded {
        public var status: BlueskyContracts2.Chat.Bsky.Group.Reply.RequestJoin.Status
        public var convo: Bluesky.ChatBskyConvoDefsConvoView?

        public init(status: BlueskyContracts2.Chat.Bsky.Group.Reply.RequestJoin.Status, convo: Bluesky.ChatBskyConvoDefsConvoView? = nil) {
            self.status = status
            self.convo = convo
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Group.Request.CreateJoinLink.JoinRule {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "anyone": .anyone
            case "followedByOwner": .followedByOwner
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .anyone: "anyone"
        case .followedByOwner: "followedByOwner"
        case .other(let value): value
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Group.Request.CreateJoinLink {
    public enum JoinRule: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case anyone
        case followedByOwner
        case other(String)
    }
}

extension BlueskyContracts2.Chat.Bsky.Group.Request.EditJoinLink.JoinRule {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "anyone": .anyone
            case "followedByOwner": .followedByOwner
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .anyone: "anyone"
        case .followedByOwner: "followedByOwner"
        case .other(let value): value
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Group.Request.EditJoinLink {
    public enum JoinRule: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case anyone
        case followedByOwner
        case other(String)
    }
}

extension BlueskyContracts2.Chat.Bsky.Group.Reply.GetJoinLinkPreviews.JoinLinkPreviews {
    public static var coder: Bluesky.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["$type"] == .string("chat.bsky.group.defs#joinLinkPreviewView") {
                    return .chatBskyGroupDefsJoinLinkPreviewView(try Bluesky.ChatBskyGroupDefsJoinLinkPreviewView.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("chat.bsky.group.defs#disabledJoinLinkPreviewView") {
                    return .chatBskyGroupDefsDisabledJoinLinkPreviewView(try Bluesky.ChatBskyGroupDefsDisabledJoinLinkPreviewView.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("chat.bsky.group.defs#invalidJoinLinkPreviewView") {
                    return .chatBskyGroupDefsInvalidJoinLinkPreviewView(try Bluesky.ChatBskyGroupDefsInvalidJoinLinkPreviewView.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .chatBskyGroupDefsJoinLinkPreviewView(let value): try Bluesky.ChatBskyGroupDefsJoinLinkPreviewView.coder.json(value)
                case .chatBskyGroupDefsDisabledJoinLinkPreviewView(let value): try Bluesky.ChatBskyGroupDefsDisabledJoinLinkPreviewView.coder.json(value)
                case .chatBskyGroupDefsInvalidJoinLinkPreviewView(let value): try Bluesky.ChatBskyGroupDefsInvalidJoinLinkPreviewView.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension BlueskyContracts2.Chat.Bsky.Group.Reply.GetJoinLinkPreviews {
    public enum JoinLinkPreviews: Hashable, Sendable, JSON.Coded {
        indirect case chatBskyGroupDefsJoinLinkPreviewView(Bluesky.ChatBskyGroupDefsJoinLinkPreviewView)
        indirect case chatBskyGroupDefsDisabledJoinLinkPreviewView(Bluesky.ChatBskyGroupDefsDisabledJoinLinkPreviewView)
        indirect case chatBskyGroupDefsInvalidJoinLinkPreviewView(Bluesky.ChatBskyGroupDefsInvalidJoinLinkPreviewView)
        case other(JSON)
    }
}

extension BlueskyContracts2.Chat.Bsky.Group.Reply.RequestJoin.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "joined": .joined
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .joined: "joined"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Group.Reply.RequestJoin {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case joined
        case pending
        case other(String)
    }
}
