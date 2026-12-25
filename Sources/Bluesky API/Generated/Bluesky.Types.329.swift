import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoServerDefsInviteCodeUse: Hashable, Sendable, JSON.Coded {
        @Named("usedBy")
        public var usedBy: String
        @Named("usedAt")
        public var usedAt: String

        public init(usedBy: String, usedAt: String) {
            self.usedBy = usedBy
            self.usedAt = usedAt
        }
    }
}
