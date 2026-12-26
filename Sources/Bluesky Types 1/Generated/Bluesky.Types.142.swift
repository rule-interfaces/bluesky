public import Bluesky
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros
public import W3C_DID
import W3C_DID_JSON

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsRepoViewNotFound: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ToolsOzoneModerationDefsRepoViewNotFound.TypeValue
        public var did: Coder::Coder.Text<W3C.DID>

        public init(did: Coder::Coder.Text<W3C.DID>) {
            self.did = did
            self.type = .toolsOzoneModerationDefsRepoViewNotFound
        }

        private init(type: Bluesky.ToolsOzoneModerationDefsRepoViewNotFound.TypeValue, did: Coder::Coder.Text<W3C.DID>) {
            self.type = type
            self.did = did
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsRepoViewNotFound.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ToolsOzoneModerationDefsRepoViewNotFound {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolsOzoneModerationDefsRepoViewNotFound = "tools.ozone.moderation.defs#repoViewNotFound"
    }
}
