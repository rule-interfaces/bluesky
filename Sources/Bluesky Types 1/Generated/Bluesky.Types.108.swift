public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneInboxAppealActionedSubjectLabelRef: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ToolsOzoneInboxAppealActionedSubjectLabelRef.TypeValue
        public var val: String

        public init(val: String) {
            self.val = val
            self.type = .toolsOzoneInboxAppealActionedSubjectLabelRef
        }

        private init(type: Bluesky.ToolsOzoneInboxAppealActionedSubjectLabelRef.TypeValue, val: String) {
            self.type = type
            self.val = val
        }
    }
}

extension Bluesky.ToolsOzoneInboxAppealActionedSubjectLabelRef.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ToolsOzoneInboxAppealActionedSubjectLabelRef {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolsOzoneInboxAppealActionedSubjectLabelRef = "tools.ozone.inbox.appealActionedSubject#labelRef"
    }
}
