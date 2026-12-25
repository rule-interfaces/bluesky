public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneSignatureDefsSigDetail: Hashable, Sendable, JSON.Coded {
        public var property: String
        public var value: String

        public init(property: String, value: String) {
            self.property = property
            self.value = value
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneSignatureFindRelatedAccountsRelatedAccount: Hashable, Sendable, JSON.Coded {
        public var account: Bluesky.ComAtprotoAdminDefsAccountView
        public var similarities: [Bluesky.ToolsOzoneSignatureDefsSigDetail]?

        public init(account: Bluesky.ComAtprotoAdminDefsAccountView, similarities: [Bluesky.ToolsOzoneSignatureDefsSigDetail]? = nil) {
            self.account = account
            self.similarities = similarities
        }
    }
}
