import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoSpaceNotifySpaceUpdateRegistrationExpired: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        @Named("spaceRev")
        public var spaceRev: String

        public init(type: String, spaceRev: String) {
            self.type = type
            self.spaceRev = spaceRev
        }
    }
}
