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
    public struct ToolsOzoneQueueDefsAssignmentView: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var did: Coder::Coder.Text<W3C.DID>
        public var queue: Bluesky.ToolsOzoneQueueDefsQueueView
        @Named("startAt")
        public var startAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var moderator: Bluesky.ToolsOzoneTeamDefsMember?
        @Named("endAt")
        public var endAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: Int64,
            did: Coder::Coder.Text<W3C.DID>,
            queue: Bluesky.ToolsOzoneQueueDefsQueueView,
            startAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            moderator: Bluesky.ToolsOzoneTeamDefsMember? = nil,
            endAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.did = did
            self.queue = queue
            self.startAt = startAt
            self.moderator = moderator
            self.endAt = endAt
        }
    }
}
