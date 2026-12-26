public import Bluesky
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyModerationDefsGroupConvo: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ChatBskyModerationDefsGroupConvo.TypeValue
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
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
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            joinRequestCount: Int64,
            lockStatus: Bluesky.ChatBskyModerationDefsGroupConvo.LockStatus,
            memberCount: Int64,
            memberLimit: Int64,
            name: String,
            joinLink: Bluesky.ChatBskyGroupDefsJoinLinkView? = nil
        ) {
            self.createdAt = createdAt
            self.joinRequestCount = joinRequestCount
            self.lockStatus = lockStatus
            self.memberCount = memberCount
            self.memberLimit = memberLimit
            self.name = name
            self.joinLink = joinLink
            self.type = .chatBskyModerationDefsGroupConvo
        }

        private init(
            type: Bluesky.ChatBskyModerationDefsGroupConvo.TypeValue,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            joinRequestCount: Int64,
            lockStatus: Bluesky.ChatBskyModerationDefsGroupConvo.LockStatus,
            memberCount: Int64,
            memberLimit: Int64,
            name: String,
            joinLink: Bluesky.ChatBskyGroupDefsJoinLinkView?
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

extension Bluesky.ChatBskyModerationDefsGroupConvo.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ChatBskyModerationDefsGroupConvo.LockStatus {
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

extension Bluesky.ChatBskyModerationDefsGroupConvo {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatBskyModerationDefsGroupConvo = "chat.bsky.moderation.defs#groupConvo"
    }
}

extension Bluesky.ChatBskyModerationDefsGroupConvo {
    public enum LockStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unlocked
        case locked
        case lockedPermanently
        case other(String)
    }
}
