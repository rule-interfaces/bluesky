public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoTempCheckHandleAvailabilityResultUnavailable: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ComAtprotoTempCheckHandleAvailabilityResultUnavailable.TypeValue
        public var suggestions: [Bluesky.ComAtprotoTempCheckHandleAvailabilitySuggestion]

        public init(suggestions: [Bluesky.ComAtprotoTempCheckHandleAvailabilitySuggestion]) {
            self.suggestions = suggestions
            self.type = .comAtprotoTempCheckHandleAvailabilityResultUnavailable
        }

        private init(type: Bluesky.ComAtprotoTempCheckHandleAvailabilityResultUnavailable.TypeValue, suggestions: [Bluesky.ComAtprotoTempCheckHandleAvailabilitySuggestion]) {
            self.type = type
            self.suggestions = suggestions
        }
    }
}

extension Bluesky.ComAtprotoTempCheckHandleAvailabilityResultUnavailable.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ComAtprotoTempCheckHandleAvailabilityResultUnavailable {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case comAtprotoTempCheckHandleAvailabilityResultUnavailable = "com.atproto.temp.checkHandleAvailability#resultUnavailable"
    }
}
