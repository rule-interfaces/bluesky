public import Bluesky
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsGroupConvo: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ChatBskyConvoDefsGroupConvo.TypeValue
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("lockStatus")
        public var lockStatus: Bluesky.ChatBskyConvoDefsGroupConvo.LockStatus
        @Named("lockStatusModerationOverride")
        public var lockStatusModerationOverride: Bool
        @Named("memberCount")
        public var memberCount: Int64
        @Named("memberLimit")
        public var memberLimit: Int64
        public var name: String
        @Named("joinLink")
        public var joinLink: Bluesky.ChatBskyGroupDefsJoinLinkView?
        @Named("joinRequestCount")
        public var joinRequestCount: Int64?
        @Named("unreadJoinRequestCount")
        public var unreadJoinRequestCount: Int64?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            lockStatus: Bluesky.ChatBskyConvoDefsGroupConvo.LockStatus,
            lockStatusModerationOverride: Bool,
            memberCount: Int64,
            memberLimit: Int64,
            name: String,
            joinLink: Bluesky.ChatBskyGroupDefsJoinLinkView? = nil,
            joinRequestCount: Int64? = nil,
            unreadJoinRequestCount: Int64? = nil
        ) {
            self.createdAt = createdAt
            self.lockStatus = lockStatus
            self.lockStatusModerationOverride = lockStatusModerationOverride
            self.memberCount = memberCount
            self.memberLimit = memberLimit
            self.name = name
            self.joinLink = joinLink
            self.joinRequestCount = joinRequestCount
            self.unreadJoinRequestCount = unreadJoinRequestCount
            self.type = .chatBskyConvoDefsGroupConvo
        }

        private init(
            type: Bluesky.ChatBskyConvoDefsGroupConvo.TypeValue,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            lockStatus: Bluesky.ChatBskyConvoDefsGroupConvo.LockStatus,
            lockStatusModerationOverride: Bool,
            memberCount: Int64,
            memberLimit: Int64,
            name: String,
            joinLink: Bluesky.ChatBskyGroupDefsJoinLinkView?,
            joinRequestCount: Int64?,
            unreadJoinRequestCount: Int64?
        ) {
            self.type = type
            self.createdAt = createdAt
            self.lockStatus = lockStatus
            self.lockStatusModerationOverride = lockStatusModerationOverride
            self.memberCount = memberCount
            self.memberLimit = memberLimit
            self.name = name
            self.joinLink = joinLink
            self.joinRequestCount = joinRequestCount
            self.unreadJoinRequestCount = unreadJoinRequestCount
        }
    }
}

extension Bluesky.ChatBskyConvoDefsGroupConvo.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ChatBskyConvoDefsGroupConvo.LockStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unlocked": .unlocked
            case "locked": .locked
            case "locked-permanently": .lockedPermanently
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unlocked: "unlocked"
        case .locked: "locked"
        case .lockedPermanently: "locked-permanently"
        case .other(let value): value
        }
    }
}

extension Bluesky.ChatBskyConvoDefsGroupConvo {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatBskyConvoDefsGroupConvo = "chat.bsky.convo.defs#groupConvo"
    }
}

extension Bluesky.ChatBskyConvoDefsGroupConvo {
    public enum LockStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unlocked
        case locked
        case lockedPermanently
        case other(String)
    }
}
