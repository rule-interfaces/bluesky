public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsRecordViewNotFound: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ToolsOzoneModerationDefsRecordViewNotFound.TypeValue
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>

        public init(uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>) {
            self.uri = uri
            self.type = .toolsOzoneModerationDefsRecordViewNotFound
        }

        private init(type: Bluesky.ToolsOzoneModerationDefsRecordViewNotFound.TypeValue, uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>) {
            self.type = type
            self.uri = uri
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsRecordViewNotFound.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ToolsOzoneModerationDefsRecordViewNotFound {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolsOzoneModerationDefsRecordViewNotFound = "tools.ozone.moderation.defs#recordViewNotFound"
    }
}
