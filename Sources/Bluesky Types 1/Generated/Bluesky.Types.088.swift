public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoPersonalspacePolicy: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ComAtprotoPersonalspacePolicy.TypeValue

        public init() {
            self.type = .comAtprotoPersonalspacePolicy
        }

        private init(type: Bluesky.ComAtprotoPersonalspacePolicy.TypeValue) {
            self.type = type
        }
    }
}

extension Bluesky.ComAtprotoPersonalspacePolicy.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ComAtprotoPersonalspacePolicy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case comAtprotoPersonalspacePolicy = "com.atproto.personalspace.policy"
    }
}
