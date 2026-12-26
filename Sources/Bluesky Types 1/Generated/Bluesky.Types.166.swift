public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneVerificationRevokeVerificationsRevokeError: Hashable, Sendable, JSON.Coded {
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        public var error: String

        public init(uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>, error: String) {
            self.uri = uri
            self.error = error
        }
    }
}
