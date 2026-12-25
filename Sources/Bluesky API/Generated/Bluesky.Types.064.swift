public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyUnspeccedGetAtmosphereRecordViewsRecordRef: Hashable, Sendable, JSON.Coded {
        public var uri: String
        public var cid: String?

        public init(uri: String, cid: String? = nil) {
            self.uri = uri
            self.cid = cid
        }
    }
}
