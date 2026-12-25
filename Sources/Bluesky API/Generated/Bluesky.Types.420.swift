public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsSystemMessageReferredUser: Hashable, Sendable, JSON.Coded {
        public var did: String

        public init(did: String) {
            self.did = did
        }
    }
}
