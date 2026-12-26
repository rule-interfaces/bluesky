public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoLabelDefsSelfLabels: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ComAtprotoLabelDefsSelfLabels.TypeValue
        public var values: [Bluesky.ComAtprotoLabelDefsSelfLabel]

        public init(values: [Bluesky.ComAtprotoLabelDefsSelfLabel]) {
            self.values = values
            self.type = .comAtprotoLabelDefsSelfLabels
        }

        private init(type: Bluesky.ComAtprotoLabelDefsSelfLabels.TypeValue, values: [Bluesky.ComAtprotoLabelDefsSelfLabel]) {
            self.type = type
            self.values = values
        }
    }
}

extension Bluesky.ComAtprotoLabelDefsSelfLabels.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ComAtprotoLabelDefsSelfLabels {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case comAtprotoLabelDefsSelfLabels = "com.atproto.label.defs#selfLabels"
    }
}
