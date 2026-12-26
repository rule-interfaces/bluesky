public import Bluesky
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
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
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            code: String,
            enabledStatus: Bluesky.ChatBskyGroupDefsJoinLinkView.EnabledStatus,
            requireApproval: Bool,
            joinRule: Bluesky.ChatBskyGroupDefsJoinLinkView.JoinRule,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.code = code
            self.enabledStatus = enabledStatus
            self.requireApproval = requireApproval
            self.joinRule = joinRule
            self.createdAt = createdAt
        }
    }
}

extension Bluesky.ChatBskyGroupDefsJoinLinkView.EnabledStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension Bluesky.ChatBskyGroupDefsJoinLinkView.JoinRule {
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

extension Bluesky.ChatBskyGroupDefsJoinLinkView {
    public enum EnabledStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

extension Bluesky.ChatBskyGroupDefsJoinLinkView {
    public enum JoinRule: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case anyone
        case followedByOwner
        case other(String)
    }
}
