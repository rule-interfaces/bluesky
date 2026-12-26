public import Bluesky
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros
public import W3C_DID
import W3C_DID_JSON

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsConvoView: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ToolsOzoneModerationDefsConvoView.TypeValue
        public var did: Coder::Coder.Text<W3C.DID>
        @Named("convoId")
        public var convoId: String

        public init(did: Coder::Coder.Text<W3C.DID>, convoId: String) {
            self.did = did
            self.convoId = convoId
            self.type = .toolsOzoneModerationDefsConvoView
        }

        private init(type: Bluesky.ToolsOzoneModerationDefsConvoView.TypeValue, did: Coder::Coder.Text<W3C.DID>, convoId: String) {
            self.type = type
            self.did = did
            self.convoId = convoId
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsConvoView.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ToolsOzoneModerationDefsConvoView {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolsOzoneModerationDefsConvoView = "tools.ozone.moderation.defs#convoView"
    }
}
