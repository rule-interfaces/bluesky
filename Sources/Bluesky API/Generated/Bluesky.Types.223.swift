import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneSetDefsSetView: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("setSize")
        public var setSize: Int64
        @Named("createdAt")
        public var createdAt: String
        @Named("updatedAt")
        public var updatedAt: String
        public var description: String?

        public init(name: String, setSize: Int64, createdAt: String, updatedAt: String, description: String? = nil) {
            self.name = name
            self.setSize = setSize
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
        }
    }
}
