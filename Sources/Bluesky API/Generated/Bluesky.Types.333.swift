import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneHostingGetAccountHistoryEmailConfirmed: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var email: String

        public init(type: String, email: String) {
            self.type = type
            self.email = email
        }
    }
}
