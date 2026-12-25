import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneInboxDefsPolicyView: Hashable, Sendable, JSON.Coded {
        public var key: String
        @Named("displayName")
        public var displayName: String
        public var link: String

        public init(key: String, displayName: String, link: String) {
            self.key = key
            self.displayName = displayName
            self.link = link
        }
    }
}
