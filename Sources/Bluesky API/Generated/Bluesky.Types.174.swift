import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsIdentityEvent: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var timestamp: String
        public var comment: String?
        public var handle: String?
        @Named("pdsHost")
        public var pdsHost: String?
        public var tombstone: Bool?

        public init(type: String, timestamp: String, comment: String? = nil, handle: String? = nil, pdsHost: String? = nil, tombstone: Bool? = nil) {
            self.type = type
            self.timestamp = timestamp
            self.comment = comment
            self.handle = handle
            self.pdsHost = pdsHost
            self.tombstone = tombstone
        }
    }
}
