public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoTempCheckHandleAvailabilityResultAvailable: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ComAtprotoTempCheckHandleAvailabilityResultAvailable.TypeValue

        public init() {
            self.type = .comAtprotoTempCheckHandleAvailabilityResultAvailable
        }

        private init(type: Bluesky.ComAtprotoTempCheckHandleAvailabilityResultAvailable.TypeValue) {
            self.type = type
        }
    }
}

extension Bluesky.ComAtprotoTempCheckHandleAvailabilityResultAvailable.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ComAtprotoTempCheckHandleAvailabilityResultAvailable {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case comAtprotoTempCheckHandleAvailabilityResultAvailable = "com.atproto.temp.checkHandleAvailability#resultAvailable"
    }
}
