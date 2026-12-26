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
public import W3C_DID
import W3C_DID_JSON

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneVerificationDefsVerificationView: Hashable, Sendable, JSON.Coded {
        public var issuer: Coder::Coder.Text<W3C.DID>
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        public var subject: Coder::Coder.Text<W3C.DID>
        public var handle: Coder::Coder.Text<Bluesky.ATProtocol.Handle>
        @Named("displayName")
        public var displayName: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("revokeReason")
        public var revokeReason: String?
        @Named("revokedAt")
        public var revokedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("revokedBy")
        public var revokedBy: Coder::Coder.Text<W3C.DID>?
        @Named("subjectProfile")
        public var subjectProfile: JSON?
        @Named("issuerProfile")
        public var issuerProfile: JSON?
        @Named("subjectRepo")
        public var subjectRepo: Bluesky.ToolsOzoneVerificationDefsVerificationView.SubjectRepo?
        @Named("issuerRepo")
        public var issuerRepo: Bluesky.ToolsOzoneVerificationDefsVerificationView.IssuerRepo?

        public init(
            issuer: Coder::Coder.Text<W3C.DID>,
            uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
            subject: Coder::Coder.Text<W3C.DID>,
            handle: Coder::Coder.Text<Bluesky.ATProtocol.Handle>,
            displayName: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            revokeReason: String? = nil,
            revokedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            revokedBy: Coder::Coder.Text<W3C.DID>? = nil,
            subjectProfile: JSON? = nil,
            issuerProfile: JSON? = nil,
            subjectRepo: Bluesky.ToolsOzoneVerificationDefsVerificationView.SubjectRepo? = nil,
            issuerRepo: Bluesky.ToolsOzoneVerificationDefsVerificationView.IssuerRepo? = nil
        ) {
            self.issuer = issuer
            self.uri = uri
            self.subject = subject
            self.handle = handle
            self.displayName = displayName
            self.createdAt = createdAt
            self.revokeReason = revokeReason
            self.revokedAt = revokedAt
            self.revokedBy = revokedBy
            self.subjectProfile = subjectProfile
            self.issuerProfile = issuerProfile
            self.subjectRepo = subjectRepo
            self.issuerRepo = issuerRepo
        }
    }
}

extension Bluesky.ToolsOzoneVerificationDefsVerificationView.SubjectRepo {
    public static var coder: Bluesky.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#repoViewDetail") {
                    return .toolsOzoneModerationDefsRepoViewDetailMember(try Bluesky.ToolsOzoneModerationDefsRepoViewDetailMember.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#repoViewNotFound") {
                    return .toolsOzoneModerationDefsRepoViewNotFound(try Bluesky.ToolsOzoneModerationDefsRepoViewNotFound.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .toolsOzoneModerationDefsRepoViewDetailMember(let value): try Bluesky.ToolsOzoneModerationDefsRepoViewDetailMember.coder.json(value)
                case .toolsOzoneModerationDefsRepoViewNotFound(let value): try Bluesky.ToolsOzoneModerationDefsRepoViewNotFound.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Bluesky.ToolsOzoneVerificationDefsVerificationView.IssuerRepo {
    public static var coder: Bluesky.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#repoViewDetail") {
                    return .toolsOzoneModerationDefsRepoViewDetailMember(try Bluesky.ToolsOzoneModerationDefsRepoViewDetailMember.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#repoViewNotFound") {
                    return .toolsOzoneModerationDefsRepoViewNotFound(try Bluesky.ToolsOzoneModerationDefsRepoViewNotFound.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .toolsOzoneModerationDefsRepoViewDetailMember(let value): try Bluesky.ToolsOzoneModerationDefsRepoViewDetailMember.coder.json(value)
                case .toolsOzoneModerationDefsRepoViewNotFound(let value): try Bluesky.ToolsOzoneModerationDefsRepoViewNotFound.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Bluesky.ToolsOzoneVerificationDefsVerificationView {
    public enum SubjectRepo: Hashable, Sendable, JSON.Coded {
        indirect case toolsOzoneModerationDefsRepoViewDetailMember(Bluesky.ToolsOzoneModerationDefsRepoViewDetailMember)
        indirect case toolsOzoneModerationDefsRepoViewNotFound(Bluesky.ToolsOzoneModerationDefsRepoViewNotFound)
        case other(JSON)
    }
}

extension Bluesky.ToolsOzoneVerificationDefsVerificationView {
    public enum IssuerRepo: Hashable, Sendable, JSON.Coded {
        indirect case toolsOzoneModerationDefsRepoViewDetailMember(Bluesky.ToolsOzoneModerationDefsRepoViewDetailMember)
        indirect case toolsOzoneModerationDefsRepoViewNotFound(Bluesky.ToolsOzoneModerationDefsRepoViewNotFound)
        case other(JSON)
    }
}
