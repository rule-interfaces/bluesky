public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneInboxAppealActionedSubjectTakedownRef: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ToolsOzoneInboxAppealActionedSubjectTakedownRef.TypeValue

        public init() {
            self.type = .toolsOzoneInboxAppealActionedSubjectTakedownRef
        }

        private init(type: Bluesky.ToolsOzoneInboxAppealActionedSubjectTakedownRef.TypeValue) {
            self.type = type
        }
    }
}

extension Bluesky.ToolsOzoneInboxAppealActionedSubjectTakedownRef.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ToolsOzoneInboxAppealActionedSubjectTakedownRef {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolsOzoneInboxAppealActionedSubjectTakedownRef = "tools.ozone.inbox.appealActionedSubject#takedownRef"
    }
}
