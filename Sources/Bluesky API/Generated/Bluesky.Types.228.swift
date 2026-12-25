import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneVerificationGrantVerificationsVerificationInput: Hashable, Sendable, JSON.Coded {
        public var subject: String
        public var handle: String
        @Named("displayName")
        public var displayName: String
        @Named("createdAt")
        public var createdAt: String?

        public init(subject: String, handle: String, displayName: String, createdAt: String? = nil) {
            self.subject = subject
            self.handle = handle
            self.displayName = displayName
            self.createdAt = createdAt
        }
    }
}
