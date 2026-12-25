import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoSyncListReposByCollectionRepo: Hashable, Sendable, JSON.Coded {
        public var did: String

        public init(did: String) {
            self.did = did
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoTempCheckHandleAvailabilityResultAvailable: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoTempCheckHandleAvailabilityResultUnavailable: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var suggestions: [Bluesky.ComAtprotoTempCheckHandleAvailabilitySuggestion]

        public init(type: String, suggestions: [Bluesky.ComAtprotoTempCheckHandleAvailabilitySuggestion]) {
            self.type = type
            self.suggestions = suggestions
        }
    }
}
