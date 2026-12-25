import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyGroupDefsJoinLinkViewerState: Hashable, Sendable, JSON.Coded {
        @Named("requestedAt")
        public var requestedAt: String?

        public init(requestedAt: String? = nil) {
            self.requestedAt = requestedAt
        }
    }
}
