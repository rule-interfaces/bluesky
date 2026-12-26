public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneInboxDefsAccountPreview: Hashable, Sendable, JSON.Coded {
        public var handle: Coder::Coder.Text<Bluesky.ATProtocol.Handle>?
        public var profile: JSON?

        public init(handle: Coder::Coder.Text<Bluesky.ATProtocol.Handle>? = nil, profile: JSON? = nil) {
            self.handle = handle
            self.profile = profile
        }
    }
}
