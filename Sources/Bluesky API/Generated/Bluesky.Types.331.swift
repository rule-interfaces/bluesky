import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneHostingGetAccountHistoryAccountCreated: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var email: String?
        public var handle: String?

        public init(type: String, email: String? = nil, handle: String? = nil) {
            self.type = type
            self.email = email
            self.handle = handle
        }
    }
}
