import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyGroupDefsDisabledJoinLinkPreviewView: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var code: String

        public init(type: String, code: String) {
            self.type = type
            self.code = code
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyGroupDefsInvalidJoinLinkPreviewView: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var code: String

        public init(type: String, code: String) {
            self.type = type
            self.code = code
        }
    }
}
