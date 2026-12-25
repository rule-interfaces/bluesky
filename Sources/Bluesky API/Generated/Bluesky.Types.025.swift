public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoRepoStrongRef: Hashable, Sendable, JSON.Coded {
        public var uri: String
        public var cid: String

        public init(uri: String, cid: String) {
            self.uri = uri
            self.cid = cid
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyEmbedGetEmbedExternalViewValidationError: Hashable, Sendable, JSON.Coded {
        public var code: Bluesky.AppBskyEmbedGetEmbedExternalViewValidationError.Code
        public var message: String

        public init(code: Bluesky.AppBskyEmbedGetEmbedExternalViewValidationError.Code, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension Bluesky.AppBskyEmbedGetEmbedExternalViewValidationError {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case unsupportedRecordType
        case recordUnavailable
        case urlMismatch
        case untrustedDestination
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "UnsupportedRecordType": .unsupportedRecordType
                case "RecordUnavailable": .recordUnavailable
                case "UrlMismatch": .urlMismatch
                case "UntrustedDestination": .untrustedDestination
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .unsupportedRecordType: "UnsupportedRecordType"
            case .recordUnavailable: "RecordUnavailable"
            case .urlMismatch: "UrlMismatch"
            case .untrustedDestination: "UntrustedDestination"
            case .other(let value): value
            }
        }
    }
}
