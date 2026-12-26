public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Bluesky_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros
public import W3C_DID
import W3C_DID_JSON

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyActorDefsProfileViewBasic: Hashable, Sendable, JSON.Coded {
        public var did: Coder::Coder.Text<W3C.DID>
        public var handle: Coder::Coder.Text<Bluesky.ATProtocol.Handle>
        @Named("displayName")
        public var displayName: String?
        public var avatar: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var associated: Bluesky.AppBskyActorDefsProfileAssociated?
        public var viewer: Bluesky.AppBskyActorDefsViewerState?
        public var labels: [Bluesky.ComAtprotoLabelDefsLabel]?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("chatDisabled")
        public var chatDisabled: Bool?
        public var verification: Bluesky.AppBskyActorDefsVerificationState?
        public var kind: Bluesky.ChatBskyActorDefsProfileViewBasic.Kind?

        public init(
            did: Coder::Coder.Text<W3C.DID>,
            handle: Coder::Coder.Text<Bluesky.ATProtocol.Handle>,
            displayName: String? = nil,
            avatar: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            associated: Bluesky.AppBskyActorDefsProfileAssociated? = nil,
            viewer: Bluesky.AppBskyActorDefsViewerState? = nil,
            labels: [Bluesky.ComAtprotoLabelDefsLabel]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            chatDisabled: Bool? = nil,
            verification: Bluesky.AppBskyActorDefsVerificationState? = nil,
            kind: Bluesky.ChatBskyActorDefsProfileViewBasic.Kind? = nil
        ) {
            self.did = did
            self.handle = handle
            self.displayName = displayName
            self.avatar = avatar
            self.associated = associated
            self.viewer = viewer
            self.labels = labels
            self.createdAt = createdAt
            self.chatDisabled = chatDisabled
            self.verification = verification
            self.kind = kind
        }
    }
}

extension Bluesky.ChatBskyActorDefsProfileViewBasic.Kind {
    public static var coder: Bluesky.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["$type"] == .string("chat.bsky.actor.defs#groupConvoMember") {
                    return .chatBskyActorDefsGroupConvoMember(try Bluesky.ChatBskyActorDefsGroupConvoMember.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("chat.bsky.actor.defs#directConvoMember") {
                    return .chatBskyActorDefsDirectConvoMember(try Bluesky.ChatBskyActorDefsDirectConvoMember.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("chat.bsky.actor.defs#pastGroupConvoMember") {
                    return .chatBskyActorDefsPastGroupConvoMember(try Bluesky.ChatBskyActorDefsPastGroupConvoMember.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .chatBskyActorDefsDirectConvoMember(let value): try Bluesky.ChatBskyActorDefsDirectConvoMember.coder.json(value)
                case .chatBskyActorDefsGroupConvoMember(let value): try Bluesky.ChatBskyActorDefsGroupConvoMember.coder.json(value)
                case .chatBskyActorDefsPastGroupConvoMember(let value): try Bluesky.ChatBskyActorDefsPastGroupConvoMember.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Bluesky.ChatBskyActorDefsProfileViewBasic {
    public enum Kind: Hashable, Sendable, JSON.Coded {
        indirect case chatBskyActorDefsDirectConvoMember(Bluesky.ChatBskyActorDefsDirectConvoMember)
        indirect case chatBskyActorDefsGroupConvoMember(Bluesky.ChatBskyActorDefsGroupConvoMember)
        indirect case chatBskyActorDefsPastGroupConvoMember(Bluesky.ChatBskyActorDefsPastGroupConvoMember)
        case other(JSON)
    }
}
