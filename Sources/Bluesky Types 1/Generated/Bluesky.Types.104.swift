public import Bluesky
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_5646
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_5646
public import JSON_Macros
public import W3C_DID
import W3C_DID_JSON

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneCommunicationDefsTemplateView: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        @Named("contentMarkdown")
        public var contentMarkdown: String
        public var disabled: Bool
        @Named("lastUpdatedBy")
        public var lastUpdatedBy: Coder::Coder.Text<W3C.DID>
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var subject: String?
        public var lang: Coder::Coder.Text<IETF.RFC.`5646`.Tag>?

        public init(
            id: String,
            name: String,
            contentMarkdown: String,
            disabled: Bool,
            lastUpdatedBy: Coder::Coder.Text<W3C.DID>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            subject: String? = nil,
            lang: Coder::Coder.Text<IETF.RFC.`5646`.Tag>? = nil
        ) {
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
