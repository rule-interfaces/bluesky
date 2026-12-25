import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyGroupDefsJoinLinkView: Hashable, Sendable, JSON.Coded {
        public var code: String
        @Named("enabledStatus")
        public var enabledStatus: Bluesky.ChatBskyGroupDefsJoinLinkView.EnabledStatus
        @Named("requireApproval")
        public var requireApproval: Bool
        @Named("joinRule")
        public var joinRule: Bluesky.ChatBskyGroupDefsJoinLinkView.JoinRule
        @Named("createdAt")
        public var createdAt: String

        public init(
            code: String,
            enabledStatus: Bluesky.ChatBskyGroupDefsJoinLinkView.EnabledStatus,
            requireApproval: Bool,
            joinRule: Bluesky.ChatBskyGroupDefsJoinLinkView.JoinRule,
            createdAt: String
        ) {
            self.code = code
            self.enabledStatus = enabledStatus
            self.requireApproval = requireApproval
            self.joinRule = joinRule
            self.createdAt = createdAt
        }
    }
}

extension Bluesky.ChatBskyGroupDefsJoinLinkView {
    public enum EnabledStatus: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case enabled
        case disabled
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "enabled": .enabled
                case "disabled": .disabled
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .enabled: "enabled"
            case .disabled: "disabled"
            case .other(let value): value
            }
        }
    }
}

extension Bluesky.ChatBskyGroupDefsJoinLinkView {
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
