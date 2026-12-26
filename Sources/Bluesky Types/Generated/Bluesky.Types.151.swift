public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsRecordView: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ToolsOzoneModerationDefsRecordView.TypeValue
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        public var cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>
        public var value: JSON
        @Named("blobCids")
        public var blobCids: [Coder::Coder.Text<Bluesky.ATProtocol.CID>]
        @Named("indexedAt")
        public var indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var moderation: Bluesky.ToolsOzoneModerationDefsModeration
        public var repo: Bluesky.ToolsOzoneModerationDefsRepoView

        public init(
            uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
            cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>,
            value: JSON,
            blobCids: [Coder::Coder.Text<Bluesky.ATProtocol.CID>],
            indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            moderation: Bluesky.ToolsOzoneModerationDefsModeration,
            repo: Bluesky.ToolsOzoneModerationDefsRepoView
        ) {
            self.uri = uri
            self.cid = cid
            self.value = value
            self.blobCids = blobCids
            self.indexedAt = indexedAt
            self.moderation = moderation
            self.repo = repo
            self.type = .toolsOzoneModerationDefsRecordView
        }

        private init(
            type: Bluesky.ToolsOzoneModerationDefsRecordView.TypeValue,
            uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
            cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>,
            value: JSON,
            blobCids: [Coder::Coder.Text<Bluesky.ATProtocol.CID>],
            indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            moderation: Bluesky.ToolsOzoneModerationDefsModeration,
            repo: Bluesky.ToolsOzoneModerationDefsRepoView
        ) {
            self.type = type
            self.uri = uri
            self.cid = cid
            self.value = value
            self.blobCids = blobCids
            self.indexedAt = indexedAt
            self.moderation = moderation
            self.repo = repo
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsRecordView.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ToolsOzoneModerationDefsRecordView {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolsOzoneModerationDefsRecordView = "tools.ozone.moderation.defs#recordView"
    }
}
