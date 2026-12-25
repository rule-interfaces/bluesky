import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoLabelDefsSelfLabels: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var values: [Bluesky.ComAtprotoLabelDefsSelfLabel]

        public init(type: String, values: [Bluesky.ComAtprotoLabelDefsSelfLabel]) {
            self.type = type
            self.values = values
        }
    }
}
