public import Bluesky
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoLabelDefsSelfLabel: Hashable, Sendable, JSON.Coded {
        public var val: String

        public init(val: String) {
            self.val = val
        }
    }
}
