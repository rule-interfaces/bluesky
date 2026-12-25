import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyGroupDefsJoinRequestConvoView: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        @Named("convoId")
        public var convoId: String
        public var name: String
        public var owner: Bluesky.ChatBskyActorDefsProfileViewBasic
        @Named("memberCount")
        public var memberCount: Int64
        @Named("memberLimit")
        public var memberLimit: Int64
        public var viewer: Bluesky.ChatBskyGroupDefsJoinLinkViewerState

        public init(
            type: String,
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
