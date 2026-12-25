import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneHostingGetAccountHistoryHandleUpdated: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var handle: String

        public init(type: String, handle: String) {
            self.type = type
            self.handle = handle
        }
    }
}
