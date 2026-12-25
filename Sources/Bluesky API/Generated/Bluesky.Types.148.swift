import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneCommunicationDefsTemplateView: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        @Named("contentMarkdown")
        public var contentMarkdown: String
        public var disabled: Bool
        @Named("lastUpdatedBy")
        public var lastUpdatedBy: String
        @Named("createdAt")
        public var createdAt: String
        @Named("updatedAt")
        public var updatedAt: String
        public var subject: String?
        public var lang: String?

        public init(id: String, name: String, contentMarkdown: String, disabled: Bool, lastUpdatedBy: String, createdAt: String, updatedAt: String, subject: String? = nil, lang: String? = nil) {
            self.id = id
            self.name = name
            self.contentMarkdown = contentMarkdown
            self.disabled = disabled
            self.lastUpdatedBy = lastUpdatedBy
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.subject = subject
            self.lang = lang
        }
    }
}
