import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsGroupConvo: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        @Named("createdAt")
        public var createdAt: String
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
            type: String,
            createdAt: String,
            lockStatus: Bluesky.ChatBskyConvoDefsGroupConvo.LockStatus,
            lockStatusModerationOverride: Bool,
            memberCount: Int64,
            memberLimit: Int64,
            name: String,
            joinLink: Bluesky.ChatBskyGroupDefsJoinLinkView? = nil,
            joinRequestCount: Int64? = nil,
            unreadJoinRequestCount: Int64? = nil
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

extension Bluesky.ChatBskyConvoDefsGroupConvo {
    public enum LockStatus: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case unlocked
        case locked
        case lockedPermanently
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "unlocked": .unlocked
                case "locked": .locked
                case "locked-permanently": .lockedPermanently
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .unlocked: "unlocked"
            case .locked: "locked"
            case .lockedPermanently: "locked-permanently"
            case .other(let value): value
            }
        }
    }
}
