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
    public struct ToolsOzoneTeamListOnlineMembersOnlineMember: Hashable, Sendable, JSON.Coded {
        public var did: Coder::Coder.Text<W3C.DID>
        @Named("lastActive")
        public var lastActive: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(did: Coder::Coder.Text<W3C.DID>, lastActive: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.did = did
            self.lastActive = lastActive
        }
    }
}
