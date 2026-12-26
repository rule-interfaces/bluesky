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
    public struct Convo: Convo.Interface, Sendable {
        public protocol Interface {
            func acceptConvo(_ request: BlueskyContracts2.Chat.Bsky.Convo.Request.AcceptConvo) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Convo.Reply.AcceptConvo
            func addReaction(_ request: BlueskyContracts2.Chat.Bsky.Convo.Request.AddReaction) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Convo.Reply.AddReaction
            func deleteMessageForSelf(_ request: BlueskyContracts2.Chat.Bsky.Convo.Request.DeleteMessageForSelf) async throws(Bluesky.Failure) -> Bluesky.ChatBskyConvoDefsDeletedMessageView
            func getConvo(_ query: BlueskyContracts2.Chat.Bsky.Convo.Request.GetConvoQuery) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Convo.Reply.GetConvo
            func getConvoAvailability(
                _ query: BlueskyContracts2.Chat.Bsky.Convo.Request.GetConvoAvailabilityQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Convo.Reply.GetConvoAvailability
            func getConvoForMembers(
                _ query: BlueskyContracts2.Chat.Bsky.Convo.Request.GetConvoForMembersQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Convo.Reply.GetConvoForMembers
            func getConvoMembers(_ query: BlueskyContracts2.Chat.Bsky.Convo.Request.GetConvoMembersQuery) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Convo.Reply.GetConvoMembers
            func getLog(_ query: BlueskyContracts2.Chat.Bsky.Convo.Request.GetLogQuery) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Convo.Reply.GetLog
            func getMessages(_ query: BlueskyContracts2.Chat.Bsky.Convo.Request.GetMessagesQuery) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Convo.Reply.GetMessages
            func getUnreadCounts(_ query: BlueskyContracts2.Chat.Bsky.Convo.Request.GetUnreadCountsQuery) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Convo.Reply.GetUnreadCounts
            func leaveConvo(_ request: BlueskyContracts2.Chat.Bsky.Convo.Request.LeaveConvo) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Convo.Reply.LeaveConvo
            func listConvoRequests(_ query: BlueskyContracts2.Chat.Bsky.Convo.Request.ListConvoRequestsQuery) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Convo.Reply.ListConvoRequests
            func listConvos(_ query: BlueskyContracts2.Chat.Bsky.Convo.Request.ListConvosQuery) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Convo.Reply.ListConvos
            func lockConvo(_ request: BlueskyContracts2.Chat.Bsky.Convo.Request.LockConvo) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Convo.Reply.LockConvo
            func muteConvo(_ request: BlueskyContracts2.Chat.Bsky.Convo.Request.MuteConvo) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Convo.Reply.MuteConvo
            func removeReaction(_ request: BlueskyContracts2.Chat.Bsky.Convo.Request.RemoveReaction) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Convo.Reply.RemoveReaction
            func sendMessage(_ request: BlueskyContracts2.Chat.Bsky.Convo.Request.SendMessage) async throws(Bluesky.Failure) -> Bluesky.ChatBskyConvoDefsMessageView
            func sendMessageBatch(_ request: BlueskyContracts2.Chat.Bsky.Convo.Request.SendMessageBatch) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Convo.Reply.SendMessageBatch
            func unlockConvo(_ request: BlueskyContracts2.Chat.Bsky.Convo.Request.UnlockConvo) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Convo.Reply.UnlockConvo
            func unmuteConvo(_ request: BlueskyContracts2.Chat.Bsky.Convo.Request.UnmuteConvo) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Convo.Reply.UnmuteConvo
            func updateAllRead(_ request: BlueskyContracts2.Chat.Bsky.Convo.Request.UpdateAllRead) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Convo.Reply.UpdateAllRead
            func updateRead(_ request: BlueskyContracts2.Chat.Bsky.Convo.Request.UpdateRead) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Convo.Reply.UpdateRead
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo: HTTP.Interface {}

extension BlueskyContracts2.Chat.Bsky.Convo.AcceptConvo: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/chat.bsky.convo.acceptConvo"
        HTTP.Body.json(BlueskyContracts2.Chat.Bsky.Convo.Request.AcceptConvo.self)
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.AddReaction: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/chat.bsky.convo.addReaction"
        HTTP.Body.json(BlueskyContracts2.Chat.Bsky.Convo.Request.AddReaction.self)
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.DeleteMessageForSelf: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/chat.bsky.convo.deleteMessageForSelf"
        HTTP.Body.json(BlueskyContracts2.Chat.Bsky.Convo.Request.DeleteMessageForSelf.self)
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.GetConvo: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/chat.bsky.convo.getConvo"
        HTTP.Query.form(BlueskyContracts2.Chat.Bsky.Convo.Request.GetConvoQuery.self)
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.GetConvoAvailability: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/chat.bsky.convo.getConvoAvailability"
        HTTP.Query.form(BlueskyContracts2.Chat.Bsky.Convo.Request.GetConvoAvailabilityQuery.self).atLeast(1, "members") { $0.members.count }
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.GetConvoForMembers: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/chat.bsky.convo.getConvoForMembers"
        HTTP.Query.form(BlueskyContracts2.Chat.Bsky.Convo.Request.GetConvoForMembersQuery.self).atLeast(1, "members") { $0.members.count }
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.GetConvoMembers: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/chat.bsky.convo.getConvoMembers"
        HTTP.Query.form(BlueskyContracts2.Chat.Bsky.Convo.Request.GetConvoMembersQuery.self)
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.GetLog: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/chat.bsky.convo.getLog"
        HTTP.Query.form(BlueskyContracts2.Chat.Bsky.Convo.Request.GetLogQuery.self)
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.GetMessages: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/chat.bsky.convo.getMessages"
        HTTP.Query.form(BlueskyContracts2.Chat.Bsky.Convo.Request.GetMessagesQuery.self)
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.GetUnreadCounts: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/chat.bsky.convo.getUnreadCounts"
        HTTP.Query.form(BlueskyContracts2.Chat.Bsky.Convo.Request.GetUnreadCountsQuery.self)
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.LeaveConvo: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/chat.bsky.convo.leaveConvo"
        HTTP.Body.json(BlueskyContracts2.Chat.Bsky.Convo.Request.LeaveConvo.self)
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.ListConvoRequests: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/chat.bsky.convo.listConvoRequests"
        HTTP.Query.form(BlueskyContracts2.Chat.Bsky.Convo.Request.ListConvoRequestsQuery.self)
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.ListConvos: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/chat.bsky.convo.listConvos"
        HTTP.Query.form(BlueskyContracts2.Chat.Bsky.Convo.Request.ListConvosQuery.self)
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.LockConvo: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/chat.bsky.convo.lockConvo"
        HTTP.Body.json(BlueskyContracts2.Chat.Bsky.Convo.Request.LockConvo.self)
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.MuteConvo: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/chat.bsky.convo.muteConvo"
        HTTP.Body.json(BlueskyContracts2.Chat.Bsky.Convo.Request.MuteConvo.self)
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.RemoveReaction: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/chat.bsky.convo.removeReaction"
        HTTP.Body.json(BlueskyContracts2.Chat.Bsky.Convo.Request.RemoveReaction.self)
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.SendMessage: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/chat.bsky.convo.sendMessage"
        HTTP.Body.json(BlueskyContracts2.Chat.Bsky.Convo.Request.SendMessage.self)
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.SendMessageBatch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/chat.bsky.convo.sendMessageBatch"
        HTTP.Body.json(BlueskyContracts2.Chat.Bsky.Convo.Request.SendMessageBatch.self)
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.UnlockConvo: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/chat.bsky.convo.unlockConvo"
        HTTP.Body.json(BlueskyContracts2.Chat.Bsky.Convo.Request.UnlockConvo.self)
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.UnmuteConvo: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/chat.bsky.convo.unmuteConvo"
        HTTP.Body.json(BlueskyContracts2.Chat.Bsky.Convo.Request.UnmuteConvo.self)
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.UpdateAllRead: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/chat.bsky.convo.updateAllRead"
        HTTP.Body.json(BlueskyContracts2.Chat.Bsky.Convo.Request.UpdateAllRead.self)
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.UpdateRead: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/chat.bsky.convo.updateRead"
        HTTP.Body.json(BlueskyContracts2.Chat.Bsky.Convo.Request.UpdateRead.self)
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo {
    public enum Request {}
}

extension BlueskyContracts2.Chat.Bsky.Convo.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AcceptConvo: Hashable, Sendable, JSON.Coded {
        @Named("convoId")
        public var convoId: String

        public init(convoId: String) {
            self.convoId = convoId
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddReaction: Hashable, Sendable, JSON.Coded {
        @Named("convoId")
        public var convoId: String
        @Named("messageId")
        public var messageId: String
        public var value: String

        public init(convoId: String, messageId: String, value: String) {
            self.convoId = convoId
            self.messageId = messageId
            self.value = value
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteMessageForSelf: Hashable, Sendable, JSON.Coded {
        @Named("convoId")
        public var convoId: String
        @Named("messageId")
        public var messageId: String

        public init(convoId: String, messageId: String) {
            self.convoId = convoId
            self.messageId = messageId
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetConvoQuery: Hashable, Sendable, Form.Coded {
        @Named("convoId")
        public var convoId: String

        public init(convoId: String) {
            self.convoId = convoId
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetConvoAvailabilityQuery: Hashable, Sendable, Form.Coded {
        public var members: [Coder::Coder.Text<W3C.DID>]

        public init(members: [Coder::Coder.Text<W3C.DID>]) {
            self.members = members
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetConvoForMembersQuery: Hashable, Sendable, Form.Coded {
        public var members: [Coder::Coder.Text<W3C.DID>]

        public init(members: [Coder::Coder.Text<W3C.DID>]) {
            self.members = members
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetConvoMembersQuery: Hashable, Sendable, Form.Coded {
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

extension BlueskyContracts2.Chat.Bsky.Convo.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetLogQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?

        public init(cursor: String? = nil) {
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetMessagesQuery: Hashable, Sendable, Form.Coded {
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

extension BlueskyContracts2.Chat.Bsky.Convo.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetUnreadCountsQuery: Hashable, Sendable, Form.Coded {
        @Named("includeGroupChats")
        public var includeGroupChats: Bool?

        public init(includeGroupChats: Bool? = nil) {
            self.includeGroupChats = includeGroupChats
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LeaveConvo: Hashable, Sendable, JSON.Coded {
        @Named("convoId")
        public var convoId: String

        public init(convoId: String) {
            self.convoId = convoId
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListConvoRequestsQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var cursor: String?

        public init(limit: Int64? = nil, cursor: String? = nil) {
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListConvosQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var cursor: String?
        @Named("readState")
        public var readState: String?
        public var status: String?
        public var kind: String?
        @Named("lockStatus")
        public var lockStatus: String?

        public init(limit: Int64? = nil, cursor: String? = nil, readState: String? = nil, status: String? = nil, kind: String? = nil, lockStatus: String? = nil) {
            self.limit = limit
            self.cursor = cursor
            self.readState = readState
            self.status = status
            self.kind = kind
            self.lockStatus = lockStatus
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LockConvo: Hashable, Sendable, JSON.Coded {
        @Named("convoId")
        public var convoId: String

        public init(convoId: String) {
            self.convoId = convoId
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MuteConvo: Hashable, Sendable, JSON.Coded {
        @Named("convoId")
        public var convoId: String

        public init(convoId: String) {
            self.convoId = convoId
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveReaction: Hashable, Sendable, JSON.Coded {
        @Named("convoId")
        public var convoId: String
        @Named("messageId")
        public var messageId: String
        public var value: String

        public init(convoId: String, messageId: String, value: String) {
            self.convoId = convoId
            self.messageId = messageId
            self.value = value
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendMessage: Hashable, Sendable, JSON.Coded {
        @Named("convoId")
        public var convoId: String
        public var message: Bluesky.ChatBskyConvoDefsMessageInput

        public init(convoId: String, message: Bluesky.ChatBskyConvoDefsMessageInput) {
            self.convoId = convoId
            self.message = message
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendMessageBatch: Hashable, Sendable, JSON.Coded {
        public var items: [Bluesky.ChatBskyConvoSendMessageBatchBatchItem]

        public init(items: [Bluesky.ChatBskyConvoSendMessageBatchBatchItem]) {
            self.items = items
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnlockConvo: Hashable, Sendable, JSON.Coded {
        @Named("convoId")
        public var convoId: String

        public init(convoId: String) {
            self.convoId = convoId
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnmuteConvo: Hashable, Sendable, JSON.Coded {
        @Named("convoId")
        public var convoId: String

        public init(convoId: String) {
            self.convoId = convoId
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAllRead: Hashable, Sendable, JSON.Coded {
        public var status: BlueskyContracts2.Chat.Bsky.Convo.Request.UpdateAllRead.Status?

        public init(status: BlueskyContracts2.Chat.Bsky.Convo.Request.UpdateAllRead.Status? = nil) {
            self.status = status
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateRead: Hashable, Sendable, JSON.Coded {
        @Named("convoId")
        public var convoId: String
        @Named("messageId")
        public var messageId: String?

        public init(convoId: String, messageId: String? = nil) {
            self.convoId = convoId
            self.messageId = messageId
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo {
    public enum Reply {}
}

extension BlueskyContracts2.Chat.Bsky.Convo.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AcceptConvo: Hashable, Sendable, JSON.Coded {
        public var rev: String?

        public init(rev: String? = nil) {
            self.rev = rev
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddReaction: Hashable, Sendable, JSON.Coded {
        public var message: Bluesky.ChatBskyConvoDefsMessageView

        public init(message: Bluesky.ChatBskyConvoDefsMessageView) {
            self.message = message
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetConvo: Hashable, Sendable, JSON.Coded {
        public var convo: Bluesky.ChatBskyConvoDefsConvoView

        public init(convo: Bluesky.ChatBskyConvoDefsConvoView) {
            self.convo = convo
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetConvoAvailability: Hashable, Sendable, JSON.Coded {
        @Named("canChat")
        public var canChat: Bool
        public var convo: Bluesky.ChatBskyConvoDefsConvoView?

        public init(canChat: Bool, convo: Bluesky.ChatBskyConvoDefsConvoView? = nil) {
            self.canChat = canChat
            self.convo = convo
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetConvoForMembers: Hashable, Sendable, JSON.Coded {
        public var convo: Bluesky.ChatBskyConvoDefsConvoView

        public init(convo: Bluesky.ChatBskyConvoDefsConvoView) {
            self.convo = convo
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetConvoMembers: Hashable, Sendable, JSON.Coded {
        public var members: [Bluesky.ChatBskyActorDefsProfileViewBasic]
        public var cursor: String?

        public init(members: [Bluesky.ChatBskyActorDefsProfileViewBasic], cursor: String? = nil) {
            self.members = members
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetLog: Hashable, Sendable, JSON.Coded {
        public var logs: [BlueskyContracts2.Chat.Bsky.Convo.Reply.GetLog.Logs]
        public var cursor: String?

        public init(logs: [BlueskyContracts2.Chat.Bsky.Convo.Reply.GetLog.Logs], cursor: String? = nil) {
            self.logs = logs
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetMessages: Hashable, Sendable, JSON.Coded {
        public var messages: [BlueskyContracts2.Chat.Bsky.Convo.Reply.GetMessages.Messages]
        public var cursor: String?
        @Named("relatedProfiles")
        public var relatedProfiles: [Bluesky.ChatBskyActorDefsProfileViewBasic]?

        public init(messages: [BlueskyContracts2.Chat.Bsky.Convo.Reply.GetMessages.Messages], cursor: String? = nil, relatedProfiles: [Bluesky.ChatBskyActorDefsProfileViewBasic]? = nil) {
            self.messages = messages
            self.cursor = cursor
            self.relatedProfiles = relatedProfiles
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetUnreadCounts: Hashable, Sendable, JSON.Coded {
        @Named("unreadAcceptedConvos")
        public var unreadAcceptedConvos: Int64
        @Named("unreadRequestConvos")
        public var unreadRequestConvos: Int64

        public init(unreadAcceptedConvos: Int64, unreadRequestConvos: Int64) {
            self.unreadAcceptedConvos = unreadAcceptedConvos
            self.unreadRequestConvos = unreadRequestConvos
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LeaveConvo: Hashable, Sendable, JSON.Coded {
        @Named("convoId")
        public var convoId: String
        public var rev: String

        public init(convoId: String, rev: String) {
            self.convoId = convoId
            self.rev = rev
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListConvoRequests: Hashable, Sendable, JSON.Coded {
        public var requests: [BlueskyContracts2.Chat.Bsky.Convo.Reply.ListConvoRequests.Requests]
        public var cursor: String?

        public init(requests: [BlueskyContracts2.Chat.Bsky.Convo.Reply.ListConvoRequests.Requests], cursor: String? = nil) {
            self.requests = requests
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListConvos: Hashable, Sendable, JSON.Coded {
        public var convos: [Bluesky.ChatBskyConvoDefsConvoView]
        public var cursor: String?

        public init(convos: [Bluesky.ChatBskyConvoDefsConvoView], cursor: String? = nil) {
            self.convos = convos
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LockConvo: Hashable, Sendable, JSON.Coded {
        public var convo: Bluesky.ChatBskyConvoDefsConvoView

        public init(convo: Bluesky.ChatBskyConvoDefsConvoView) {
            self.convo = convo
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MuteConvo: Hashable, Sendable, JSON.Coded {
        public var convo: Bluesky.ChatBskyConvoDefsConvoView

        public init(convo: Bluesky.ChatBskyConvoDefsConvoView) {
            self.convo = convo
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveReaction: Hashable, Sendable, JSON.Coded {
        public var message: Bluesky.ChatBskyConvoDefsMessageView

        public init(message: Bluesky.ChatBskyConvoDefsMessageView) {
            self.message = message
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendMessageBatch: Hashable, Sendable, JSON.Coded {
        public var items: [Bluesky.ChatBskyConvoDefsMessageView]

        public init(items: [Bluesky.ChatBskyConvoDefsMessageView]) {
            self.items = items
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnlockConvo: Hashable, Sendable, JSON.Coded {
        public var convo: Bluesky.ChatBskyConvoDefsConvoView

        public init(convo: Bluesky.ChatBskyConvoDefsConvoView) {
            self.convo = convo
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnmuteConvo: Hashable, Sendable, JSON.Coded {
        public var convo: Bluesky.ChatBskyConvoDefsConvoView

        public init(convo: Bluesky.ChatBskyConvoDefsConvoView) {
            self.convo = convo
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAllRead: Hashable, Sendable, JSON.Coded {
        @Named("updatedCount")
        public var updatedCount: Int64

        public init(updatedCount: Int64) {
            self.updatedCount = updatedCount
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateRead: Hashable, Sendable, JSON.Coded {
        public var convo: Bluesky.ChatBskyConvoDefsConvoView

        public init(convo: Bluesky.ChatBskyConvoDefsConvoView) {
            self.convo = convo
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.Reply.GetLog.Logs {
    public static var coder: Bluesky.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#logAddReaction") {
                    return .chatBskyConvoDefsLogAddReaction(try Bluesky.ChatBskyConvoDefsLogAddReaction.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#logRemoveReaction") {
                    return .chatBskyConvoDefsLogRemoveReaction(try Bluesky.ChatBskyConvoDefsLogRemoveReaction.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#logAddMember") {
                    return .chatBskyConvoDefsLogAddMember(try Bluesky.ChatBskyConvoDefsLogAddMember.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#logRemoveMember") {
                    return .chatBskyConvoDefsLogRemoveMember(try Bluesky.ChatBskyConvoDefsLogRemoveMember.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#logMemberJoin") {
                    return .chatBskyConvoDefsLogMemberJoin(try Bluesky.ChatBskyConvoDefsLogMemberJoin.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#logMemberLeave") {
                    return .chatBskyConvoDefsLogMemberLeave(try Bluesky.ChatBskyConvoDefsLogMemberLeave.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#logLockConvo") {
                    return .chatBskyConvoDefsLogLockConvo(try Bluesky.ChatBskyConvoDefsLogLockConvo.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#logUnlockConvo") {
                    return .chatBskyConvoDefsLogUnlockConvo(try Bluesky.ChatBskyConvoDefsLogUnlockConvo.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#logLockConvoPermanently") {
                    return .chatBskyConvoDefsLogLockConvoPermanently(try Bluesky.ChatBskyConvoDefsLogLockConvoPermanently.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#logCreateMessage") {
                    return .chatBskyConvoDefsLogCreateMessage(try Bluesky.ChatBskyConvoDefsLogCreateMessage.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#logDeleteMessage") {
                    return .chatBskyConvoDefsLogDeleteMessage(try Bluesky.ChatBskyConvoDefsLogDeleteMessage.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#logReadMessage") {
                    return .chatBskyConvoDefsLogReadMessage(try Bluesky.ChatBskyConvoDefsLogReadMessage.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#logReadConvo") {
                    return .chatBskyConvoDefsLogReadConvo(try Bluesky.ChatBskyConvoDefsLogReadConvo.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#logEditGroup") {
                    return .chatBskyConvoDefsLogEditGroup(try Bluesky.ChatBskyConvoDefsLogEditGroup.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#logCreateJoinLink") {
                    return .chatBskyConvoDefsLogCreateJoinLink(try Bluesky.ChatBskyConvoDefsLogCreateJoinLink.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#logEditJoinLink") {
                    return .chatBskyConvoDefsLogEditJoinLink(try Bluesky.ChatBskyConvoDefsLogEditJoinLink.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#logEnableJoinLink") {
                    return .chatBskyConvoDefsLogEnableJoinLink(try Bluesky.ChatBskyConvoDefsLogEnableJoinLink.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#logDisableJoinLink") {
                    return .chatBskyConvoDefsLogDisableJoinLink(try Bluesky.ChatBskyConvoDefsLogDisableJoinLink.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#logIncomingJoinRequest") {
                    return .chatBskyConvoDefsLogIncomingJoinRequest(try Bluesky.ChatBskyConvoDefsLogIncomingJoinRequest.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#logApproveJoinRequest") {
                    return .chatBskyConvoDefsLogApproveJoinRequest(try Bluesky.ChatBskyConvoDefsLogApproveJoinRequest.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#logRejectJoinRequest") {
                    return .chatBskyConvoDefsLogRejectJoinRequest(try Bluesky.ChatBskyConvoDefsLogRejectJoinRequest.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#logWithdrawIncomingJoinRequest") {
                    return .chatBskyConvoDefsLogWithdrawIncomingJoinRequest(try Bluesky.ChatBskyConvoDefsLogWithdrawIncomingJoinRequest.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#logBeginConvo") {
                    return .chatBskyConvoDefsLogBeginConvo(try Bluesky.ChatBskyConvoDefsLogBeginConvo.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#logAcceptConvo") {
                    return .chatBskyConvoDefsLogAcceptConvo(try Bluesky.ChatBskyConvoDefsLogAcceptConvo.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#logLeaveConvo") {
                    return .chatBskyConvoDefsLogLeaveConvo(try Bluesky.ChatBskyConvoDefsLogLeaveConvo.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#logMuteConvo") {
                    return .chatBskyConvoDefsLogMuteConvo(try Bluesky.ChatBskyConvoDefsLogMuteConvo.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#logUnmuteConvo") {
                    return .chatBskyConvoDefsLogUnmuteConvo(try Bluesky.ChatBskyConvoDefsLogUnmuteConvo.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#logOutgoingJoinRequest") {
                    return .chatBskyConvoDefsLogOutgoingJoinRequest(try Bluesky.ChatBskyConvoDefsLogOutgoingJoinRequest.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#logWithdrawOutgoingJoinRequest") {
                    return .chatBskyConvoDefsLogWithdrawOutgoingJoinRequest(try Bluesky.ChatBskyConvoDefsLogWithdrawOutgoingJoinRequest.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#logReadJoinRequests") {
                    return .chatBskyConvoDefsLogReadJoinRequests(try Bluesky.ChatBskyConvoDefsLogReadJoinRequests.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .chatBskyConvoDefsLogBeginConvo(let value): try Bluesky.ChatBskyConvoDefsLogBeginConvo.coder.json(value)
                case .chatBskyConvoDefsLogAcceptConvo(let value): try Bluesky.ChatBskyConvoDefsLogAcceptConvo.coder.json(value)
                case .chatBskyConvoDefsLogLeaveConvo(let value): try Bluesky.ChatBskyConvoDefsLogLeaveConvo.coder.json(value)
                case .chatBskyConvoDefsLogMuteConvo(let value): try Bluesky.ChatBskyConvoDefsLogMuteConvo.coder.json(value)
                case .chatBskyConvoDefsLogUnmuteConvo(let value): try Bluesky.ChatBskyConvoDefsLogUnmuteConvo.coder.json(value)
                case .chatBskyConvoDefsLogCreateMessage(let value): try Bluesky.ChatBskyConvoDefsLogCreateMessage.coder.json(value)
                case .chatBskyConvoDefsLogDeleteMessage(let value): try Bluesky.ChatBskyConvoDefsLogDeleteMessage.coder.json(value)
                case .chatBskyConvoDefsLogReadMessage(let value): try Bluesky.ChatBskyConvoDefsLogReadMessage.coder.json(value)
                case .chatBskyConvoDefsLogAddReaction(let value): try Bluesky.ChatBskyConvoDefsLogAddReaction.coder.json(value)
                case .chatBskyConvoDefsLogRemoveReaction(let value): try Bluesky.ChatBskyConvoDefsLogRemoveReaction.coder.json(value)
                case .chatBskyConvoDefsLogReadConvo(let value): try Bluesky.ChatBskyConvoDefsLogReadConvo.coder.json(value)
                case .chatBskyConvoDefsLogAddMember(let value): try Bluesky.ChatBskyConvoDefsLogAddMember.coder.json(value)
                case .chatBskyConvoDefsLogRemoveMember(let value): try Bluesky.ChatBskyConvoDefsLogRemoveMember.coder.json(value)
                case .chatBskyConvoDefsLogMemberJoin(let value): try Bluesky.ChatBskyConvoDefsLogMemberJoin.coder.json(value)
                case .chatBskyConvoDefsLogMemberLeave(let value): try Bluesky.ChatBskyConvoDefsLogMemberLeave.coder.json(value)
                case .chatBskyConvoDefsLogLockConvo(let value): try Bluesky.ChatBskyConvoDefsLogLockConvo.coder.json(value)
                case .chatBskyConvoDefsLogUnlockConvo(let value): try Bluesky.ChatBskyConvoDefsLogUnlockConvo.coder.json(value)
                case .chatBskyConvoDefsLogLockConvoPermanently(let value): try Bluesky.ChatBskyConvoDefsLogLockConvoPermanently.coder.json(value)
                case .chatBskyConvoDefsLogEditGroup(let value): try Bluesky.ChatBskyConvoDefsLogEditGroup.coder.json(value)
                case .chatBskyConvoDefsLogCreateJoinLink(let value): try Bluesky.ChatBskyConvoDefsLogCreateJoinLink.coder.json(value)
                case .chatBskyConvoDefsLogEditJoinLink(let value): try Bluesky.ChatBskyConvoDefsLogEditJoinLink.coder.json(value)
                case .chatBskyConvoDefsLogEnableJoinLink(let value): try Bluesky.ChatBskyConvoDefsLogEnableJoinLink.coder.json(value)
                case .chatBskyConvoDefsLogDisableJoinLink(let value): try Bluesky.ChatBskyConvoDefsLogDisableJoinLink.coder.json(value)
                case .chatBskyConvoDefsLogIncomingJoinRequest(let value): try Bluesky.ChatBskyConvoDefsLogIncomingJoinRequest.coder.json(value)
                case .chatBskyConvoDefsLogApproveJoinRequest(let value): try Bluesky.ChatBskyConvoDefsLogApproveJoinRequest.coder.json(value)
                case .chatBskyConvoDefsLogRejectJoinRequest(let value): try Bluesky.ChatBskyConvoDefsLogRejectJoinRequest.coder.json(value)
                case .chatBskyConvoDefsLogOutgoingJoinRequest(let value): try Bluesky.ChatBskyConvoDefsLogOutgoingJoinRequest.coder.json(value)
                case .chatBskyConvoDefsLogWithdrawIncomingJoinRequest(let value): try Bluesky.ChatBskyConvoDefsLogWithdrawIncomingJoinRequest.coder.json(value)
                case .chatBskyConvoDefsLogWithdrawOutgoingJoinRequest(let value): try Bluesky.ChatBskyConvoDefsLogWithdrawOutgoingJoinRequest.coder.json(value)
                case .chatBskyConvoDefsLogReadJoinRequests(let value): try Bluesky.ChatBskyConvoDefsLogReadJoinRequests.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.Reply.GetLog {
    public enum Logs: Hashable, Sendable, JSON.Coded {
        indirect case chatBskyConvoDefsLogBeginConvo(Bluesky.ChatBskyConvoDefsLogBeginConvo)
        indirect case chatBskyConvoDefsLogAcceptConvo(Bluesky.ChatBskyConvoDefsLogAcceptConvo)
        indirect case chatBskyConvoDefsLogLeaveConvo(Bluesky.ChatBskyConvoDefsLogLeaveConvo)
        indirect case chatBskyConvoDefsLogMuteConvo(Bluesky.ChatBskyConvoDefsLogMuteConvo)
        indirect case chatBskyConvoDefsLogUnmuteConvo(Bluesky.ChatBskyConvoDefsLogUnmuteConvo)
        indirect case chatBskyConvoDefsLogCreateMessage(Bluesky.ChatBskyConvoDefsLogCreateMessage)
        indirect case chatBskyConvoDefsLogDeleteMessage(Bluesky.ChatBskyConvoDefsLogDeleteMessage)
        indirect case chatBskyConvoDefsLogReadMessage(Bluesky.ChatBskyConvoDefsLogReadMessage)
        indirect case chatBskyConvoDefsLogAddReaction(Bluesky.ChatBskyConvoDefsLogAddReaction)
        indirect case chatBskyConvoDefsLogRemoveReaction(Bluesky.ChatBskyConvoDefsLogRemoveReaction)
        indirect case chatBskyConvoDefsLogReadConvo(Bluesky.ChatBskyConvoDefsLogReadConvo)
        indirect case chatBskyConvoDefsLogAddMember(Bluesky.ChatBskyConvoDefsLogAddMember)
        indirect case chatBskyConvoDefsLogRemoveMember(Bluesky.ChatBskyConvoDefsLogRemoveMember)
        indirect case chatBskyConvoDefsLogMemberJoin(Bluesky.ChatBskyConvoDefsLogMemberJoin)
        indirect case chatBskyConvoDefsLogMemberLeave(Bluesky.ChatBskyConvoDefsLogMemberLeave)
        indirect case chatBskyConvoDefsLogLockConvo(Bluesky.ChatBskyConvoDefsLogLockConvo)
        indirect case chatBskyConvoDefsLogUnlockConvo(Bluesky.ChatBskyConvoDefsLogUnlockConvo)
        indirect case chatBskyConvoDefsLogLockConvoPermanently(Bluesky.ChatBskyConvoDefsLogLockConvoPermanently)
        indirect case chatBskyConvoDefsLogEditGroup(Bluesky.ChatBskyConvoDefsLogEditGroup)
        indirect case chatBskyConvoDefsLogCreateJoinLink(Bluesky.ChatBskyConvoDefsLogCreateJoinLink)
        indirect case chatBskyConvoDefsLogEditJoinLink(Bluesky.ChatBskyConvoDefsLogEditJoinLink)
        indirect case chatBskyConvoDefsLogEnableJoinLink(Bluesky.ChatBskyConvoDefsLogEnableJoinLink)
        indirect case chatBskyConvoDefsLogDisableJoinLink(Bluesky.ChatBskyConvoDefsLogDisableJoinLink)
        indirect case chatBskyConvoDefsLogIncomingJoinRequest(Bluesky.ChatBskyConvoDefsLogIncomingJoinRequest)
        indirect case chatBskyConvoDefsLogApproveJoinRequest(Bluesky.ChatBskyConvoDefsLogApproveJoinRequest)
        indirect case chatBskyConvoDefsLogRejectJoinRequest(Bluesky.ChatBskyConvoDefsLogRejectJoinRequest)
        indirect case chatBskyConvoDefsLogOutgoingJoinRequest(Bluesky.ChatBskyConvoDefsLogOutgoingJoinRequest)
        indirect case chatBskyConvoDefsLogWithdrawIncomingJoinRequest(Bluesky.ChatBskyConvoDefsLogWithdrawIncomingJoinRequest)
        indirect case chatBskyConvoDefsLogWithdrawOutgoingJoinRequest(Bluesky.ChatBskyConvoDefsLogWithdrawOutgoingJoinRequest)
        indirect case chatBskyConvoDefsLogReadJoinRequests(Bluesky.ChatBskyConvoDefsLogReadJoinRequests)
        case other(JSON)
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.Reply.GetMessages.Messages {
    public static var coder: Bluesky.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#messageView") {
                    return .chatBskyConvoDefsMessageViewMember(try Bluesky.ChatBskyConvoDefsMessageViewMember.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#deletedMessageView") {
                    return .chatBskyConvoDefsDeletedMessageViewMember(try Bluesky.ChatBskyConvoDefsDeletedMessageViewMember.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#systemMessageView") {
                    return .chatBskyConvoDefsSystemMessageViewMember(try Bluesky.ChatBskyConvoDefsSystemMessageViewMember.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .chatBskyConvoDefsMessageViewMember(let value): try Bluesky.ChatBskyConvoDefsMessageViewMember.coder.json(value)
                case .chatBskyConvoDefsDeletedMessageViewMember(let value): try Bluesky.ChatBskyConvoDefsDeletedMessageViewMember.coder.json(value)
                case .chatBskyConvoDefsSystemMessageViewMember(let value): try Bluesky.ChatBskyConvoDefsSystemMessageViewMember.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.Reply.GetMessages {
    public enum Messages: Hashable, Sendable, JSON.Coded {
        indirect case chatBskyConvoDefsMessageViewMember(Bluesky.ChatBskyConvoDefsMessageViewMember)
        indirect case chatBskyConvoDefsDeletedMessageViewMember(Bluesky.ChatBskyConvoDefsDeletedMessageViewMember)
        indirect case chatBskyConvoDefsSystemMessageViewMember(Bluesky.ChatBskyConvoDefsSystemMessageViewMember)
        case other(JSON)
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.Reply.ListConvoRequests.Requests {
    public static var coder: Bluesky.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["$type"] == .string("chat.bsky.group.defs#joinRequestConvoView") {
                    return .chatBskyGroupDefsJoinRequestConvoView(try Bluesky.ChatBskyGroupDefsJoinRequestConvoView.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#convoView") {
                    return .chatBskyConvoDefsConvoViewMember(try Bluesky.ChatBskyConvoDefsConvoViewMember.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .chatBskyConvoDefsConvoViewMember(let value): try Bluesky.ChatBskyConvoDefsConvoViewMember.coder.json(value)
                case .chatBskyGroupDefsJoinRequestConvoView(let value): try Bluesky.ChatBskyGroupDefsJoinRequestConvoView.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.Reply.ListConvoRequests {
    public enum Requests: Hashable, Sendable, JSON.Coded {
        indirect case chatBskyConvoDefsConvoViewMember(Bluesky.ChatBskyConvoDefsConvoViewMember)
        indirect case chatBskyGroupDefsJoinRequestConvoView(Bluesky.ChatBskyGroupDefsJoinRequestConvoView)
        case other(JSON)
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.Request.UpdateAllRead.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "request": .request
            case "accepted": .accepted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .request: "request"
        case .accepted: "accepted"
        case .other(let value): value
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Convo.Request.UpdateAllRead {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case request
        case accepted
        case other(String)
    }
}
