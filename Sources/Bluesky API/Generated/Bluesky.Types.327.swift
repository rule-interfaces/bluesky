import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyModerationDefsGroupConvo: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        @Named("createdAt")
        public var createdAt: String
        @Named("joinRequestCount")
        public var joinRequestCount: Int64
        @Named("lockStatus")
        public var lockStatus: Bluesky.ChatBskyModerationDefsGroupConvo.LockStatus
        @Named("memberCount")
        public var memberCount: Int64
        @Named("memberLimit")
        public var memberLimit: Int64
        public var name: String
        @Named("joinLink")
        public var joinLink: Bluesky.ChatBskyGroupDefsJoinLinkView?

        public init(
            type: String,
            createdAt: String,
            joinRequestCount: Int64,
            lockStatus: Bluesky.ChatBskyModerationDefsGroupConvo.LockStatus,
            memberCount: Int64,
            memberLimit: Int64,
            name: String,
            joinLink: Bluesky.ChatBskyGroupDefsJoinLinkView? = nil
        ) {
            self.type = type
            self.createdAt = createdAt
            self.joinRequestCount = joinRequestCount
            self.lockStatus = lockStatus
            self.memberCount = memberCount
            self.memberLimit = memberLimit
            self.name = name
            self.joinLink = joinLink
        }
    }
}

extension Bluesky.ChatBskyModerationDefsGroupConvo {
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
