import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyGroupDefsJoinLinkPreviewView: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        @Named("convoId")
        public var convoId: String
        public var code: String
        public var name: String
        public var owner: Bluesky.ChatBskyActorDefsProfileViewBasic
        @Named("memberCount")
        public var memberCount: Int64
        @Named("memberLimit")
        public var memberLimit: Int64
        @Named("requireApproval")
        public var requireApproval: Bool
        @Named("joinRule")
        public var joinRule: Bluesky.ChatBskyGroupDefsJoinLinkPreviewView.JoinRule
        public var convo: Bluesky.ChatBskyConvoDefsConvoView?
        public var viewer: Bluesky.ChatBskyGroupDefsJoinLinkViewerState?

        public init(
            type: String,
            convoId: String,
            code: String,
            name: String,
            owner: Bluesky.ChatBskyActorDefsProfileViewBasic,
            memberCount: Int64,
            memberLimit: Int64,
            requireApproval: Bool,
            joinRule: Bluesky.ChatBskyGroupDefsJoinLinkPreviewView.JoinRule,
            convo: Bluesky.ChatBskyConvoDefsConvoView? = nil,
            viewer: Bluesky.ChatBskyGroupDefsJoinLinkViewerState? = nil
        ) {
            self.type = type
            self.convoId = convoId
            self.code = code
            self.name = name
            self.owner = owner
            self.memberCount = memberCount
            self.memberLimit = memberLimit
            self.requireApproval = requireApproval
            self.joinRule = joinRule
            self.convo = convo
            self.viewer = viewer
        }
    }
}

extension Bluesky.ChatBskyGroupDefsJoinLinkPreviewView {
    public enum JoinRule: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case anyone
        case followedByOwner
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "anyone": .anyone
                case "followedByOwner": .followedByOwner
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .anyone: "anyone"
            case .followedByOwner: "followedByOwner"
            case .other(let value): value
            }
        }
    }
}
