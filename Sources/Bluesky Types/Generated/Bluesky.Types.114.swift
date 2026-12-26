public import Bluesky
public import Bluesky_Types_1
public import JSON
public import JSON_Macros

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
