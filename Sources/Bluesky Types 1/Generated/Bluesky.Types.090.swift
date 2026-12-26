public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoManagedspacePolicy: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ComAtprotoManagedspacePolicy.TypeValue
        @Named("managingApp")
        public var managingApp: String
        @Named("publishPolicy")
        public var publishPolicy: Bool?

        public init(managingApp: String, publishPolicy: Bool? = nil) {
            self.managingApp = managingApp
            self.publishPolicy = publishPolicy
            self.type = .comAtprotoManagedspacePolicy
        }

        private init(type: Bluesky.ComAtprotoManagedspacePolicy.TypeValue, managingApp: String, publishPolicy: Bool?) {
            self.type = type
            self.managingApp = managingApp
            self.publishPolicy = publishPolicy
        }
    }
}

extension Bluesky.ComAtprotoManagedspacePolicy.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ComAtprotoManagedspacePolicy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case comAtprotoManagedspacePolicy = "com.atproto.managedspace.policy"
    }
}
