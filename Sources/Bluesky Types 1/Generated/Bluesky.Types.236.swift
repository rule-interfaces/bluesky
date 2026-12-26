public import Bluesky
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyGroupDefsJoinLinkViewerState: Hashable, Sendable, JSON.Coded {
        @Named("requestedAt")
        public var requestedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(requestedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.requestedAt = requestedAt
        }
    }
}
