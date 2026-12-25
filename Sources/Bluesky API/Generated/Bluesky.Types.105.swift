import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsSystemMessageViewMember: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var id: String
        public var rev: String
        @Named("sentAt")
        public var sentAt: String
        public var data: Bluesky.ChatBskyConvoDefsSystemMessageViewMember.Data

        public init(type: String, id: String, rev: String, sentAt: String, data: Bluesky.ChatBskyConvoDefsSystemMessageViewMember.Data) {
            self.type = type
            self.id = id
            self.rev = rev
            self.sentAt = sentAt
            self.data = data
        }
    }
}

extension Bluesky.ChatBskyConvoDefsSystemMessageViewMember {
    public enum Data: Hashable, Sendable, JSON.Coded {
        indirect case chatBskyConvoDefsSystemMessageDataAddMember(Bluesky.ChatBskyConvoDefsSystemMessageDataAddMember)
        indirect case chatBskyConvoDefsSystemMessageDataRemoveMember(Bluesky.ChatBskyConvoDefsSystemMessageDataRemoveMember)
        indirect case chatBskyConvoDefsSystemMessageDataMemberJoin(Bluesky.ChatBskyConvoDefsSystemMessageDataMemberJoin)
        indirect case chatBskyConvoDefsSystemMessageDataMemberLeave(Bluesky.ChatBskyConvoDefsSystemMessageDataMemberLeave)
        indirect case chatBskyConvoDefsSystemMessageDataLockConvo(Bluesky.ChatBskyConvoDefsSystemMessageDataLockConvo)
        indirect case chatBskyConvoDefsSystemMessageDataUnlockConvo(Bluesky.ChatBskyConvoDefsSystemMessageDataUnlockConvo)
        indirect case chatBskyConvoDefsSystemMessageDataLockConvoPermanently(Bluesky.ChatBskyConvoDefsSystemMessageDataLockConvoPermanently)
        indirect case chatBskyConvoDefsSystemMessageDataEditGroup(Bluesky.ChatBskyConvoDefsSystemMessageDataEditGroup)
        indirect case chatBskyConvoDefsSystemMessageDataCreateJoinLink(Bluesky.ChatBskyConvoDefsSystemMessageDataCreateJoinLink)
        indirect case chatBskyConvoDefsSystemMessageDataEditJoinLink(Bluesky.ChatBskyConvoDefsSystemMessageDataEditJoinLink)
        indirect case chatBskyConvoDefsSystemMessageDataEnableJoinLink(Bluesky.ChatBskyConvoDefsSystemMessageDataEnableJoinLink)
        indirect case chatBskyConvoDefsSystemMessageDataDisableJoinLink(Bluesky.ChatBskyConvoDefsSystemMessageDataDisableJoinLink)
        case other(JSON)
        public static var coder: Bluesky.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#systemMessageDataAddMember") {
                        return .chatBskyConvoDefsSystemMessageDataAddMember(try Bluesky.ChatBskyConvoDefsSystemMessageDataAddMember.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#systemMessageDataRemoveMember") {
                        return .chatBskyConvoDefsSystemMessageDataRemoveMember(try Bluesky.ChatBskyConvoDefsSystemMessageDataRemoveMember.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#systemMessageDataMemberJoin") {
                        return .chatBskyConvoDefsSystemMessageDataMemberJoin(try Bluesky.ChatBskyConvoDefsSystemMessageDataMemberJoin.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#systemMessageDataMemberLeave") {
                        return .chatBskyConvoDefsSystemMessageDataMemberLeave(try Bluesky.ChatBskyConvoDefsSystemMessageDataMemberLeave.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#systemMessageDataLockConvo") {
                        return .chatBskyConvoDefsSystemMessageDataLockConvo(try Bluesky.ChatBskyConvoDefsSystemMessageDataLockConvo.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#systemMessageDataUnlockConvo") {
                        return .chatBskyConvoDefsSystemMessageDataUnlockConvo(try Bluesky.ChatBskyConvoDefsSystemMessageDataUnlockConvo.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#systemMessageDataLockConvoPermanently") {
                        return .chatBskyConvoDefsSystemMessageDataLockConvoPermanently(try Bluesky.ChatBskyConvoDefsSystemMessageDataLockConvoPermanently.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#systemMessageDataEditGroup") {
                        return .chatBskyConvoDefsSystemMessageDataEditGroup(try Bluesky.ChatBskyConvoDefsSystemMessageDataEditGroup.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#systemMessageDataCreateJoinLink") {
                        return .chatBskyConvoDefsSystemMessageDataCreateJoinLink(try Bluesky.ChatBskyConvoDefsSystemMessageDataCreateJoinLink.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#systemMessageDataEditJoinLink") {
                        return .chatBskyConvoDefsSystemMessageDataEditJoinLink(try Bluesky.ChatBskyConvoDefsSystemMessageDataEditJoinLink.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#systemMessageDataEnableJoinLink") {
                        return .chatBskyConvoDefsSystemMessageDataEnableJoinLink(try Bluesky.ChatBskyConvoDefsSystemMessageDataEnableJoinLink.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#systemMessageDataDisableJoinLink") {
                        return .chatBskyConvoDefsSystemMessageDataDisableJoinLink(try Bluesky.ChatBskyConvoDefsSystemMessageDataDisableJoinLink.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .chatBskyConvoDefsSystemMessageDataAddMember(let value): try Bluesky.ChatBskyConvoDefsSystemMessageDataAddMember.coder.json(value)
                    case .chatBskyConvoDefsSystemMessageDataRemoveMember(let value): try Bluesky.ChatBskyConvoDefsSystemMessageDataRemoveMember.coder.json(value)
                    case .chatBskyConvoDefsSystemMessageDataMemberJoin(let value): try Bluesky.ChatBskyConvoDefsSystemMessageDataMemberJoin.coder.json(value)
                    case .chatBskyConvoDefsSystemMessageDataMemberLeave(let value): try Bluesky.ChatBskyConvoDefsSystemMessageDataMemberLeave.coder.json(value)
                    case .chatBskyConvoDefsSystemMessageDataLockConvo(let value): try Bluesky.ChatBskyConvoDefsSystemMessageDataLockConvo.coder.json(value)
                    case .chatBskyConvoDefsSystemMessageDataUnlockConvo(let value): try Bluesky.ChatBskyConvoDefsSystemMessageDataUnlockConvo.coder.json(value)
                    case .chatBskyConvoDefsSystemMessageDataLockConvoPermanently(let value): try Bluesky.ChatBskyConvoDefsSystemMessageDataLockConvoPermanently.coder.json(value)
                    case .chatBskyConvoDefsSystemMessageDataEditGroup(let value): try Bluesky.ChatBskyConvoDefsSystemMessageDataEditGroup.coder.json(value)
                    case .chatBskyConvoDefsSystemMessageDataCreateJoinLink(let value): try Bluesky.ChatBskyConvoDefsSystemMessageDataCreateJoinLink.coder.json(value)
                    case .chatBskyConvoDefsSystemMessageDataEditJoinLink(let value): try Bluesky.ChatBskyConvoDefsSystemMessageDataEditJoinLink.coder.json(value)
                    case .chatBskyConvoDefsSystemMessageDataEnableJoinLink(let value): try Bluesky.ChatBskyConvoDefsSystemMessageDataEnableJoinLink.coder.json(value)
                    case .chatBskyConvoDefsSystemMessageDataDisableJoinLink(let value): try Bluesky.ChatBskyConvoDefsSystemMessageDataDisableJoinLink.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
