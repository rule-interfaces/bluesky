public import Bluesky
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyEmbedExternalColorRGB: Hashable, Sendable, JSON.Coded {
        public var r: Int64
        public var g: Int64
        public var b: Int64

        public init(r: Int64, g: Int64, b: Int64) {
            self.r = r
            self.g = g
            self.b = b
        }
    }
}
