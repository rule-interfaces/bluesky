public import Bluesky
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneSetDefsSetView: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("setSize")
        public var setSize: Int64
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?

        public init(name: String, setSize: Int64, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, description: String? = nil) {
            self.name = name
            self.setSize = setSize
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
        }
    }
}
