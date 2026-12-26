public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneHostingGetAccountHistoryEmailUpdated: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ToolsOzoneHostingGetAccountHistoryEmailUpdated.TypeValue
        public var email: String

        public init(email: String) {
            self.email = email
            self.type = .toolsOzoneHostingGetAccountHistoryEmailUpdated
        }

        private init(type: Bluesky.ToolsOzoneHostingGetAccountHistoryEmailUpdated.TypeValue, email: String) {
            self.type = type
            self.email = email
        }
    }
}

extension Bluesky.ToolsOzoneHostingGetAccountHistoryEmailUpdated.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ToolsOzoneHostingGetAccountHistoryEmailUpdated {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolsOzoneHostingGetAccountHistoryEmailUpdated = "tools.ozone.hosting.getAccountHistory#emailUpdated"
    }
}
