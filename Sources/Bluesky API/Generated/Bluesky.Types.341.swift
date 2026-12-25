public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneInboxDefsAccountPreview: Hashable, Sendable, JSON.Coded {
        public var handle: String?
        public var profile: JSON?

        public init(handle: String? = nil, profile: JSON? = nil) {
            self.handle = handle
            self.profile = profile
        }
    }
}
