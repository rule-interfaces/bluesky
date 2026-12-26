public import Bluesky
public import Bluesky_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyGroupDefsJoinRequestConvoView: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ChatBskyGroupDefsJoinRequestConvoView.TypeValue
        @Named("convoId")
        public var convoId: String
        public var name: String
        public var owner: Bluesky.ChatBskyActorDefsProfileViewBasic
        @Named("memberCount")
        public var memberCount: Int64
        @Named("memberLimit")
        public var memberLimit: Int64
        public var viewer: Bluesky.ChatBskyGroupDefsJoinLinkViewerState

        public init(convoId: String, name: String, owner: Bluesky.ChatBskyActorDefsProfileViewBasic, memberCount: Int64, memberLimit: Int64, viewer: Bluesky.ChatBskyGroupDefsJoinLinkViewerState) {
            self.convoId = convoId
            self.name = name
            self.owner = owner
            self.memberCount = memberCount
            self.memberLimit = memberLimit
            self.viewer = viewer
            self.type = .chatBskyGroupDefsJoinRequestConvoView
        }

        private init(
            type: Bluesky.ChatBskyGroupDefsJoinRequestConvoView.TypeValue,
            convoId: String,
            name: String,
            owner: Bluesky.ChatBskyActorDefsProfileViewBasic,
            memberCount: Int64,
            memberLimit: Int64,
            viewer: Bluesky.ChatBskyGroupDefsJoinLinkViewerState
        ) {
            self.type = type
            self.convoId = convoId
            self.name = name
            self.owner = owner
            self.memberCount = memberCount
            self.memberLimit = memberLimit
            self.viewer = viewer
        }
    }
}

extension Bluesky.ChatBskyGroupDefsJoinRequestConvoView.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ChatBskyGroupDefsJoinRequestConvoView {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatBskyGroupDefsJoinRequestConvoView = "chat.bsky.group.defs#joinRequestConvoView"
    }
}
