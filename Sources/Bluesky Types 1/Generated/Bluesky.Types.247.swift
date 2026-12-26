public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneHostingGetAccountHistoryEmailConfirmed: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ToolsOzoneHostingGetAccountHistoryEmailConfirmed.TypeValue
        public var email: String

        public init(email: String) {
            self.email = email
            self.type = .toolsOzoneHostingGetAccountHistoryEmailConfirmed
        }

        private init(type: Bluesky.ToolsOzoneHostingGetAccountHistoryEmailConfirmed.TypeValue, email: String) {
            self.type = type
            self.email = email
        }
    }
}

extension Bluesky.ToolsOzoneHostingGetAccountHistoryEmailConfirmed.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ToolsOzoneHostingGetAccountHistoryEmailConfirmed {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolsOzoneHostingGetAccountHistoryEmailConfirmed = "tools.ozone.hosting.getAccountHistory#emailConfirmed"
    }
}
