public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyUnspeccedGetPostThreadOtherV2ThreadItem: Hashable, Sendable, JSON.Coded {
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        public var depth: Int64
        public var value: Bluesky.AppBskyUnspeccedDefsThreadItemPost

        public init(uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>, depth: Int64, value: Bluesky.AppBskyUnspeccedDefsThreadItemPost) {
            self.uri = uri
            self.depth = depth
            self.value = value
        }
    }
}
