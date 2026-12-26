public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneHostingGetAccountHistoryHandleUpdated: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ToolsOzoneHostingGetAccountHistoryHandleUpdated.TypeValue
        public var handle: Coder::Coder.Text<Bluesky.ATProtocol.Handle>

        public init(handle: Coder::Coder.Text<Bluesky.ATProtocol.Handle>) {
            self.handle = handle
            self.type = .toolsOzoneHostingGetAccountHistoryHandleUpdated
        }

        private init(type: Bluesky.ToolsOzoneHostingGetAccountHistoryHandleUpdated.TypeValue, handle: Coder::Coder.Text<Bluesky.ATProtocol.Handle>) {
            self.type = type
            self.handle = handle
        }
    }
}

extension Bluesky.ToolsOzoneHostingGetAccountHistoryHandleUpdated.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ToolsOzoneHostingGetAccountHistoryHandleUpdated {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolsOzoneHostingGetAccountHistoryHandleUpdated = "tools.ozone.hosting.getAccountHistory#handleUpdated"
    }
}
