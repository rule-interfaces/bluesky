public import Bluesky
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoAdminDefsThreatSignature: Hashable, Sendable, JSON.Coded {
        public var property: String
        public var value: String

        public init(property: String, value: String) {
            self.property = property
            self.value = value
        }
    }
}
