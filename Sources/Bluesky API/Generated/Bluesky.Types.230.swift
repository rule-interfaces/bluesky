public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneVerificationGrantVerificationsGrantError: Hashable, Sendable, JSON.Coded {
        public var error: String
        public var subject: String

        public init(error: String, subject: String) {
            self.error = error
            self.subject = subject
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneVerificationRevokeVerificationsRevokeError: Hashable, Sendable, JSON.Coded {
        public var uri: String
        public var error: String

        public init(uri: String, error: String) {
            self.uri = uri
            self.error = error
        }
    }
}
