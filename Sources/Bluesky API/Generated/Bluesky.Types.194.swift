import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsRepoViewNotFound: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var did: String

        public init(type: String, did: String) {
            self.type = type
            self.did = did
        }
    }
}
