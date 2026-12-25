import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoManagedspacePolicy: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        @Named("managingApp")
        public var managingApp: String
        @Named("publishPolicy")
        public var publishPolicy: Bool?

        public init(type: String, managingApp: String, publishPolicy: Bool? = nil) {
            self.type = type
            self.managingApp = managingApp
            self.publishPolicy = publishPolicy
        }
    }
}
