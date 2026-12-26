public import Bluesky
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoServerDefsInviteCode: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var available: Int64
        public var disabled: Bool
        @Named("forAccount")
        public var forAccount: String
        @Named("createdBy")
        public var createdBy: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var uses: [Bluesky.ComAtprotoServerDefsInviteCodeUse]

        public init(
            code: String,
            available: Int64,
            disabled: Bool,
            forAccount: String,
            createdBy: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            uses: [Bluesky.ComAtprotoServerDefsInviteCodeUse]
        ) {
            self.code = code
            self.available = available
            self.disabled = disabled
            self.forAccount = forAccount
            self.createdBy = createdBy
            self.createdAt = createdAt
            self.uses = uses
        }
    }
}
