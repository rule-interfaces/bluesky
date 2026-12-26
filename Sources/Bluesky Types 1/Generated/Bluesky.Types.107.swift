public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneInboxAppealActionedSubjectActionRef: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ToolsOzoneInboxAppealActionedSubjectActionRef.TypeValue
        public var id: Int64

        public init(id: Int64) {
            self.id = id
            self.type = .toolsOzoneInboxAppealActionedSubjectActionRef
        }

        private init(type: Bluesky.ToolsOzoneInboxAppealActionedSubjectActionRef.TypeValue, id: Int64) {
            self.type = type
            self.id = id
        }
    }
}

extension Bluesky.ToolsOzoneInboxAppealActionedSubjectActionRef.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ToolsOzoneInboxAppealActionedSubjectActionRef {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolsOzoneInboxAppealActionedSubjectActionRef = "tools.ozone.inbox.appealActionedSubject#actionRef"
    }
}
