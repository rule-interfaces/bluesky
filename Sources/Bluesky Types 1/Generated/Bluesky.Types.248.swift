public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneHostingGetAccountHistoryPasswordUpdated: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ToolsOzoneHostingGetAccountHistoryPasswordUpdated.TypeValue

        public init() {
            self.type = .toolsOzoneHostingGetAccountHistoryPasswordUpdated
        }

        private init(type: Bluesky.ToolsOzoneHostingGetAccountHistoryPasswordUpdated.TypeValue) {
            self.type = type
        }
    }
}

extension Bluesky.ToolsOzoneHostingGetAccountHistoryPasswordUpdated.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ToolsOzoneHostingGetAccountHistoryPasswordUpdated {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolsOzoneHostingGetAccountHistoryPasswordUpdated = "tools.ozone.hosting.getAccountHistory#passwordUpdated"
    }
}
