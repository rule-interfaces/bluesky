public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsIdentityEvent: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ToolsOzoneModerationDefsIdentityEvent.TypeValue
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var comment: String?
        public var handle: Coder::Coder.Text<Bluesky.ATProtocol.Handle>?
        @Named("pdsHost")
        public var pdsHost: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var tombstone: Bool?

        public init(
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            comment: String? = nil,
            handle: Coder::Coder.Text<Bluesky.ATProtocol.Handle>? = nil,
            pdsHost: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            tombstone: Bool? = nil
        ) {
            self.timestamp = timestamp
            self.comment = comment
            self.handle = handle
            self.pdsHost = pdsHost
            self.tombstone = tombstone
            self.type = .toolsOzoneModerationDefsIdentityEvent
        }

        private init(
            type: Bluesky.ToolsOzoneModerationDefsIdentityEvent.TypeValue,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            comment: String?,
            handle: Coder::Coder.Text<Bluesky.ATProtocol.Handle>?,
            pdsHost: Coder::Coder.Text<IETF.RFC.`3986`.URI>?,
            tombstone: Bool?
        ) {
            self.type = type
            self.timestamp = timestamp
            self.comment = comment
            self.handle = handle
            self.pdsHost = pdsHost
            self.tombstone = tombstone
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsIdentityEvent.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ToolsOzoneModerationDefsIdentityEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolsOzoneModerationDefsIdentityEvent = "tools.ozone.moderation.defs#identityEvent"
    }
}
