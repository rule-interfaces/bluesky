import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoMemberspacePolicy: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        @Named("publicRead")
        public var publicRead: Bool?
        @Named("publicWrite")
        public var publicWrite: Bool?
        @Named("allowedApps")
        public var allowedApps: [String]?
        @Named("publishPolicy")
        public var publishPolicy: Bool?
        @Named("publishMembers")
        public var publishMembers: Bool?

        public init(type: String, publicRead: Bool? = nil, publicWrite: Bool? = nil, allowedApps: [String]? = nil, publishPolicy: Bool? = nil, publishMembers: Bool? = nil) {
            self.type = type
            self.publicRead = publicRead
            self.publicWrite = publicWrite
            self.allowedApps = allowedApps
            self.publishPolicy = publishPolicy
            self.publishMembers = publishMembers
        }
    }
}
