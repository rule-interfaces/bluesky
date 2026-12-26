public import Bluesky
public import Bluesky_Types_1
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyModerationDefsConvoView: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var rev: String
        public var kind: Bluesky.ChatBskyModerationDefsConvoView.Kind?

        public init(id: String, rev: String, kind: Bluesky.ChatBskyModerationDefsConvoView.Kind? = nil) {
            self.id = id
            self.rev = rev
            self.kind = kind
        }
    }
}

extension Bluesky.ChatBskyModerationDefsConvoView.Kind {
    public static var coder: Bluesky.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["$type"] == .string("chat.bsky.moderation.defs#groupConvo") {
                    return .chatBskyModerationDefsGroupConvo(try Bluesky.ChatBskyModerationDefsGroupConvo.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("chat.bsky.moderation.defs#directConvo") {
                    return .chatBskyModerationDefsDirectConvo(try Bluesky.ChatBskyModerationDefsDirectConvo.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .chatBskyModerationDefsDirectConvo(let value): try Bluesky.ChatBskyModerationDefsDirectConvo.coder.json(value)
                case .chatBskyModerationDefsGroupConvo(let value): try Bluesky.ChatBskyModerationDefsGroupConvo.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Bluesky.ChatBskyModerationDefsConvoView {
    public enum Kind: Hashable, Sendable, JSON.Coded {
        indirect case chatBskyModerationDefsDirectConvo(Bluesky.ChatBskyModerationDefsDirectConvo)
        indirect case chatBskyModerationDefsGroupConvo(Bluesky.ChatBskyModerationDefsGroupConvo)
        case other(JSON)
    }
}
