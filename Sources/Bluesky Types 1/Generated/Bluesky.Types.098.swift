public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoSpaceNotifySpaceUpdateRegistrationExpired: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ComAtprotoSpaceNotifySpaceUpdateRegistrationExpired.TypeValue
        @Named("spaceRev")
        public var spaceRev: Coder::Coder.Text<Bluesky.ATProtocol.TID>

        public init(spaceRev: Coder::Coder.Text<Bluesky.ATProtocol.TID>) {
            self.spaceRev = spaceRev
            self.type = .comAtprotoSpaceNotifySpaceUpdateRegistrationExpired
        }

        private init(type: Bluesky.ComAtprotoSpaceNotifySpaceUpdateRegistrationExpired.TypeValue, spaceRev: Coder::Coder.Text<Bluesky.ATProtocol.TID>) {
            self.type = type
            self.spaceRev = spaceRev
        }
    }
}

extension Bluesky.ComAtprotoSpaceNotifySpaceUpdateRegistrationExpired.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ComAtprotoSpaceNotifySpaceUpdateRegistrationExpired {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case comAtprotoSpaceNotifySpaceUpdateRegistrationExpired = "com.atproto.space.notifySpaceUpdate#registrationExpired"
    }
}
