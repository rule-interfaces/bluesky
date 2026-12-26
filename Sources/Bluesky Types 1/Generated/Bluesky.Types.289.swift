public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyRichtextFacetByteSlice: Hashable, Sendable, JSON.Coded {
        @Named("byteStart")
        public var byteStart: Int64
        @Named("byteEnd")
        public var byteEnd: Int64

        public init(byteStart: Int64, byteEnd: Int64) {
            self.byteStart = byteStart
            self.byteEnd = byteEnd
        }
    }
}
