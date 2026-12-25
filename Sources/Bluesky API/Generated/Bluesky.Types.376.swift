import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyActorDefsVerificationView: Hashable, Sendable, JSON.Coded {
        public var issuer: String
        public var uri: String
        @Named("isValid")
        public var isValid: Bool
        @Named("createdAt")
        public var createdAt: String
        @Named("issuerDisplayName")
        public var issuerDisplayName: String?
        @Named("issuerHandle")
        public var issuerHandle: String?

        public init(issuer: String, uri: String, isValid: Bool, createdAt: String, issuerDisplayName: String? = nil, issuerHandle: String? = nil) {
            self.issuer = issuer
            self.uri = uri
            self.isValid = isValid
            self.createdAt = createdAt
            self.issuerDisplayName = issuerDisplayName
            self.issuerHandle = issuerHandle
        }
    }
}
