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

extension Bluesky.API.Chat.Bsky {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Moderation: Moderation.Interface, Sendable {
        public protocol Interface {
            func getActorMetadata(_ query: Bluesky.API.Chat.Bsky.Moderation.Request.GetActorMetadataQuery) async throws(Bluesky.Failure) -> Bluesky.API.Chat.Bsky.Moderation.Reply.GetActorMetadata
            func getConvo(_ query: Bluesky.API.Chat.Bsky.Moderation.Request.GetConvoQuery) async throws(Bluesky.Failure) -> Bluesky.API.Chat.Bsky.Moderation.Reply.GetConvo
            func getConvoMembers(_ query: Bluesky.API.Chat.Bsky.Moderation.Request.GetConvoMembersQuery) async throws(Bluesky.Failure) -> Bluesky.API.Chat.Bsky.Moderation.Reply.GetConvoMembers
            func getConvos(_ query: Bluesky.API.Chat.Bsky.Moderation.Request.GetConvosQuery) async throws(Bluesky.Failure) -> Bluesky.API.Chat.Bsky.Moderation.Reply.GetConvos
            func getMessageContext(_ query: Bluesky.API.Chat.Bsky.Moderation.Request.GetMessageContextQuery) async throws(Bluesky.Failure) -> Bluesky.API.Chat.Bsky.Moderation.Reply.GetMessageContext
            func updateActorAccess(_ request: Bluesky.API.Chat.Bsky.Moderation.Request.UpdateActorAccess) async throws(Bluesky.Failure)
        }
    }
}

extension Bluesky.API.Chat.Bsky.Moderation: HTTP.Interface {}

extension Bluesky.API.Chat.Bsky.Moderation.GetActorMetadata: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/chat.bsky.moderation.getActorMetadata"
        HTTP.Query.form(Bluesky.API.Chat.Bsky.Moderation.Request.GetActorMetadataQuery.self)
    }
}

extension Bluesky.API.Chat.Bsky.Moderation.GetConvo: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/chat.bsky.moderation.getConvo"
        HTTP.Query.form(Bluesky.API.Chat.Bsky.Moderation.Request.GetConvoQuery.self)
    }
}

extension Bluesky.API.Chat.Bsky.Moderation.GetConvoMembers: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/chat.bsky.moderation.getConvoMembers"
        HTTP.Query.form(Bluesky.API.Chat.Bsky.Moderation.Request.GetConvoMembersQuery.self)
    }
}

extension Bluesky.API.Chat.Bsky.Moderation.GetConvos: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/chat.bsky.moderation.getConvos"
        HTTP.Query.form(Bluesky.API.Chat.Bsky.Moderation.Request.GetConvosQuery.self)
    }
}

extension Bluesky.API.Chat.Bsky.Moderation.GetMessageContext: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/chat.bsky.moderation.getMessageContext"
        HTTP.Query.form(Bluesky.API.Chat.Bsky.Moderation.Request.GetMessageContextQuery.self)
    }
}

extension Bluesky.API.Chat.Bsky.Moderation.UpdateActorAccess: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/chat.bsky.moderation.updateActorAccess"
        HTTP.Body.json(Bluesky.API.Chat.Bsky.Moderation.Request.UpdateActorAccess.self)
    }
}

extension Bluesky.API.Chat.Bsky.Moderation {
    public enum Request {}
}

extension Bluesky.API.Chat.Bsky.Moderation.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetActorMetadataQuery: Hashable, Sendable, Form.Coded {
        public var actor: String

        public init(actor: String) {
            self.actor = actor
        }
    }
}

extension Bluesky.API.Chat.Bsky.Moderation.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetConvoQuery: Hashable, Sendable, Form.Coded {
        @Named("convoId")
        public var convoId: String

        public init(convoId: String) {
            self.convoId = convoId
        }
    }
}

extension Bluesky.API.Chat.Bsky.Moderation.Request {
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

extension Bluesky.API.Chat.Bsky.Moderation.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetConvosQuery: Hashable, Sendable, Form.Coded {
        @Named("convoIds")
        public var convoIds: [String]

        public init(convoIds: [String]) {
            self.convoIds = convoIds
        }
    }
}

extension Bluesky.API.Chat.Bsky.Moderation.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetMessageContextQuery: Hashable, Sendable, Form.Coded {
        @Named("messageId")
        public var messageId: String
        @Named("convoId")
        public var convoId: String?
        public var before: Int64?
        public var after: Int64?
        @Named("maxInterleavedSystemMessages")
        public var maxInterleavedSystemMessages: Int64?

        public init(messageId: String, convoId: String? = nil, before: Int64? = nil, after: Int64? = nil, maxInterleavedSystemMessages: Int64? = nil) {
            self.messageId = messageId
            self.convoId = convoId
            self.before = before
            self.after = after
            self.maxInterleavedSystemMessages = maxInterleavedSystemMessages
        }
    }
}

extension Bluesky.API.Chat.Bsky.Moderation.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateActorAccess: Hashable, Sendable, JSON.Coded {
        public var actor: String
        @Named("allowAccess")
        public var allowAccess: Bool
        public var ref: String?

        public init(actor: String, allowAccess: Bool, ref: String? = nil) {
            self.actor = actor
            self.allowAccess = allowAccess
            self.ref = ref
        }
    }
}

extension Bluesky.API.Chat.Bsky.Moderation {
    public enum Reply {}
}

extension Bluesky.API.Chat.Bsky.Moderation.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetActorMetadata: Hashable, Sendable, JSON.Coded {
        public var day: Bluesky.ChatBskyModerationGetActorMetadataMetadata
        public var month: Bluesky.ChatBskyModerationGetActorMetadataMetadata
        public var all: Bluesky.ChatBskyModerationGetActorMetadataMetadata

        public init(day: Bluesky.ChatBskyModerationGetActorMetadataMetadata, month: Bluesky.ChatBskyModerationGetActorMetadataMetadata, all: Bluesky.ChatBskyModerationGetActorMetadataMetadata) {
            self.day = day
            self.month = month
            self.all = all
        }
    }
}

extension Bluesky.API.Chat.Bsky.Moderation.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetConvo: Hashable, Sendable, JSON.Coded {
        public var convo: Bluesky.ChatBskyModerationDefsConvoView

        public init(convo: Bluesky.ChatBskyModerationDefsConvoView) {
            self.convo = convo
        }
    }
}

extension Bluesky.API.Chat.Bsky.Moderation.Reply {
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

extension Bluesky.API.Chat.Bsky.Moderation.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetConvos: Hashable, Sendable, JSON.Coded {
        public var convos: [Bluesky.ChatBskyModerationDefsConvoView]

        public init(convos: [Bluesky.ChatBskyModerationDefsConvoView]) {
            self.convos = convos
        }
    }
}

extension Bluesky.API.Chat.Bsky.Moderation.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetMessageContext: Hashable, Sendable, JSON.Coded {
        public var messages: [Bluesky.API.Chat.Bsky.Moderation.Reply.GetMessageContext.Messages]

        public init(messages: [Bluesky.API.Chat.Bsky.Moderation.Reply.GetMessageContext.Messages]) {
            self.messages = messages
        }
    }
}

extension Bluesky.API.Chat.Bsky.Moderation.Reply.GetMessageContext {
    public enum Messages: Hashable, Sendable, JSON.Coded {
        indirect case chatBskyConvoDefsMessageViewMember(Bluesky.ChatBskyConvoDefsMessageViewMember)
        indirect case chatBskyConvoDefsSystemMessageViewMember(Bluesky.ChatBskyConvoDefsSystemMessageViewMember)
        case other(JSON)
        public static var coder: Bluesky.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#messageView") {
                        return .chatBskyConvoDefsMessageViewMember(try Bluesky.ChatBskyConvoDefsMessageViewMember.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#systemMessageView") {
                        return .chatBskyConvoDefsSystemMessageViewMember(try Bluesky.ChatBskyConvoDefsSystemMessageViewMember.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .chatBskyConvoDefsMessageViewMember(let value): try Bluesky.ChatBskyConvoDefsMessageViewMember.coder.json(value)
                    case .chatBskyConvoDefsSystemMessageViewMember(let value): try Bluesky.ChatBskyConvoDefsSystemMessageViewMember.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
