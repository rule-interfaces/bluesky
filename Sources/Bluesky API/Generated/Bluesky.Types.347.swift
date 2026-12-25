import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationCancelScheduledActionsFailedCancellation: Hashable, Sendable, JSON.Coded {
        public var did: String
        public var error: String
        @Named("errorCode")
        public var errorCode: String?

        public init(did: String, error: String, errorCode: String? = nil) {
            self.did = did
            self.error = error
            self.errorCode = errorCode
        }
    }
}
