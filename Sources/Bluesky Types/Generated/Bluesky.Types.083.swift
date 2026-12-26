public import Bluesky
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyGroupDefsJoinRequestView: Hashable, Sendable, JSON.Coded {
        @Named("convoId")
        public var convoId: String
        @Named("requestedBy")
        public var requestedBy: Bluesky.ChatBskyActorDefsProfileViewBasic
        @Named("requestedAt")
        public var requestedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(convoId: String, requestedBy: Bluesky.ChatBskyActorDefsProfileViewBasic, requestedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.convoId = convoId
            self.requestedBy = requestedBy
            self.requestedAt = requestedAt
        }
    }
}
