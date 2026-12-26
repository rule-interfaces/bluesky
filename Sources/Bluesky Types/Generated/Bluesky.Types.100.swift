public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Bluesky_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsRecordViewDetailMember: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ToolsOzoneModerationDefsRecordViewDetailMember.TypeValue
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        public var cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>
        public var value: JSON
        public var blobs: [Bluesky.ToolsOzoneModerationDefsBlobView]
        @Named("indexedAt")
        public var indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var moderation: Bluesky.ToolsOzoneModerationDefsModerationDetail
        public var repo: Bluesky.ToolsOzoneModerationDefsRepoView
        public var labels: [Bluesky.ComAtprotoLabelDefsLabel]?

        public init(
            uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
            cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>,
            value: JSON,
            blobs: [Bluesky.ToolsOzoneModerationDefsBlobView],
            indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            moderation: Bluesky.ToolsOzoneModerationDefsModerationDetail,
            repo: Bluesky.ToolsOzoneModerationDefsRepoView,
            labels: [Bluesky.ComAtprotoLabelDefsLabel]? = nil
        ) {
            self.uri = uri
            self.cid = cid
            self.value = value
            self.blobs = blobs
            self.indexedAt = indexedAt
            self.moderation = moderation
            self.repo = repo
            self.labels = labels
            self.type = .toolsOzoneModerationDefsRecordViewDetail
        }

        private init(
            type: Bluesky.ToolsOzoneModerationDefsRecordViewDetailMember.TypeValue,
            uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
            cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>,
            value: JSON,
            blobs: [Bluesky.ToolsOzoneModerationDefsBlobView],
            indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            moderation: Bluesky.ToolsOzoneModerationDefsModerationDetail,
            repo: Bluesky.ToolsOzoneModerationDefsRepoView,
            labels: [Bluesky.ComAtprotoLabelDefsLabel]?
        ) {
            self.type = type
            self.uri = uri
            self.cid = cid
            self.value = value
            self.blobs = blobs
            self.indexedAt = indexedAt
            self.moderation = moderation
            self.repo = repo
            self.labels = labels
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsRecordViewDetailMember.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ToolsOzoneModerationDefsRecordViewDetailMember {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolsOzoneModerationDefsRecordViewDetail = "tools.ozone.moderation.defs#recordViewDetail"
    }
}
