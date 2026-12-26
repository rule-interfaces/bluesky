public import Bluesky
public import Bluesky_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension BlueskyContracts2.Chat.Bsky {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Actor: Actor.Interface, Sendable {
        public protocol Interface {
            func deleteAccount() async throws(Bluesky.Failure) -> JSON
            func exportAccountData() async throws(Bluesky.Failure) -> String
            func getStatus() async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Actor.Reply.GetStatus
        }
    }
}

extension BlueskyContracts2.Chat.Bsky.Actor: HTTP.Interface {}

extension BlueskyContracts2.Chat.Bsky.Actor.DeleteAccount: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/chat.bsky.actor.deleteAccount"
    }
}

extension BlueskyContracts2.Chat.Bsky.Actor.ExportAccountData: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/chat.bsky.actor.exportAccountData"
    }
}

extension BlueskyContracts2.Chat.Bsky.Actor.GetStatus: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/chat.bsky.actor.getStatus"
    }
}

extension BlueskyContracts2.Chat.Bsky.Actor {
    public enum Reply {}
}

extension BlueskyContracts2.Chat.Bsky.Actor.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetStatus: Hashable, Sendable, JSON.Coded {
        @Named("chatDisabled")
        public var chatDisabled: Bool
        @Named("canCreateGroups")
        public var canCreateGroups: Bool
        @Named("groupMemberLimit")
        public var groupMemberLimit: Int64

        public init(chatDisabled: Bool, canCreateGroups: Bool, groupMemberLimit: Int64) {
            self.chatDisabled = chatDisabled
            self.canCreateGroups = canCreateGroups
            self.groupMemberLimit = groupMemberLimit
        }
    }
}
