public import Bluesky
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import W3C_DID
import W3C_DID_JSON

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoServerDefsInviteCodeUse: Hashable, Sendable, JSON.Coded {
        @Named("usedBy")
        public var usedBy: Coder::Coder.Text<W3C.DID>
        @Named("usedAt")
        public var usedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(usedBy: Coder::Coder.Text<W3C.DID>, usedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.usedBy = usedBy
            self.usedAt = usedAt
        }
    }
}
