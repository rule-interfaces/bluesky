import Coder_Macros
public import JSON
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
        public var createdAt: String
        public var uses: [Bluesky.ComAtprotoServerDefsInviteCodeUse]

        public init(code: String, available: Int64, disabled: Bool, forAccount: String, createdBy: String, createdAt: String, uses: [Bluesky.ComAtprotoServerDefsInviteCodeUse]) {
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
