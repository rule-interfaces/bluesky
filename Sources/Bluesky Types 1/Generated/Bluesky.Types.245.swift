public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneHostingGetAccountHistoryAccountCreated: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ToolsOzoneHostingGetAccountHistoryAccountCreated.TypeValue
        public var email: String?
        public var handle: Coder::Coder.Text<Bluesky.ATProtocol.Handle>?

        public init(email: String? = nil, handle: Coder::Coder.Text<Bluesky.ATProtocol.Handle>? = nil) {
            self.email = email
            self.handle = handle
            self.type = .toolsOzoneHostingGetAccountHistoryAccountCreated
        }

        private init(type: Bluesky.ToolsOzoneHostingGetAccountHistoryAccountCreated.TypeValue, email: String?, handle: Coder::Coder.Text<Bluesky.ATProtocol.Handle>?) {
            self.type = type
            self.email = email
            self.handle = handle
        }
    }
}

extension Bluesky.ToolsOzoneHostingGetAccountHistoryAccountCreated.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ToolsOzoneHostingGetAccountHistoryAccountCreated {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolsOzoneHostingGetAccountHistoryAccountCreated = "tools.ozone.hosting.getAccountHistory#accountCreated"
    }
}
