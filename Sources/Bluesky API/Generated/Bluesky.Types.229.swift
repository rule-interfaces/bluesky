import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneVerificationDefsVerificationView: Hashable, Sendable, JSON.Coded {
        public var issuer: String
        public var uri: String
        public var subject: String
        public var handle: String
        @Named("displayName")
        public var displayName: String
        @Named("createdAt")
        public var createdAt: String
        @Named("revokeReason")
        public var revokeReason: String?
        @Named("revokedAt")
        public var revokedAt: String?
        @Named("revokedBy")
        public var revokedBy: String?
        @Named("subjectProfile")
        public var subjectProfile: JSON?
        @Named("issuerProfile")
        public var issuerProfile: JSON?
        @Named("subjectRepo")
        public var subjectRepo: Bluesky.ToolsOzoneVerificationDefsVerificationView.SubjectRepo?
        @Named("issuerRepo")
        public var issuerRepo: Bluesky.ToolsOzoneVerificationDefsVerificationView.IssuerRepo?

        public init(
            issuer: String,
            uri: String,
            subject: String,
            handle: String,
            displayName: String,
            createdAt: String,
            revokeReason: String? = nil,
            revokedAt: String? = nil,
            revokedBy: String? = nil,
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

extension Bluesky.ToolsOzoneVerificationDefsVerificationView {
    public enum SubjectRepo: Hashable, Sendable, JSON.Coded {
        indirect case toolsOzoneModerationDefsRepoViewDetailMember(Bluesky.ToolsOzoneModerationDefsRepoViewDetailMember)
        indirect case toolsOzoneModerationDefsRepoViewNotFound(Bluesky.ToolsOzoneModerationDefsRepoViewNotFound)
        case other(JSON)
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
}

extension Bluesky.ToolsOzoneVerificationDefsVerificationView {
    public enum IssuerRepo: Hashable, Sendable, JSON.Coded {
        indirect case toolsOzoneModerationDefsRepoViewDetailMember(Bluesky.ToolsOzoneModerationDefsRepoViewDetailMember)
        indirect case toolsOzoneModerationDefsRepoViewNotFound(Bluesky.ToolsOzoneModerationDefsRepoViewNotFound)
        case other(JSON)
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
}
