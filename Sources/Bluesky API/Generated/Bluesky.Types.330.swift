public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoTempCheckHandleAvailabilitySuggestion: Hashable, Sendable, JSON.Coded {
        public var handle: String
        public var method: String

        public init(handle: String, method: String) {
            self.handle = handle
            self.method = method
        }
    }
}
