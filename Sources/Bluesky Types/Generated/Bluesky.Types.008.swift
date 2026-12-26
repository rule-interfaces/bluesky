public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyDraftDefsDraftView: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<Bluesky.ATProtocol.TID>
        public var draft: Bluesky.AppBskyDraftDefsDraft
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            id: Coder::Coder.Text<Bluesky.ATProtocol.TID>,
            draft: Bluesky.AppBskyDraftDefsDraft,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.id = id
            self.draft = draft
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}
