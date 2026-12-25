import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoSpaceApplyWritesCreateResult: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var uri: String
        public var cid: String
        @Named("validationStatus")
        public var validationStatus: Bluesky.ComAtprotoSpaceApplyWritesCreateResult.ValidationStatus?

        public init(type: String, uri: String, cid: String, validationStatus: Bluesky.ComAtprotoSpaceApplyWritesCreateResult.ValidationStatus? = nil) {
            self.type = type
            self.uri = uri
            self.cid = cid
            self.validationStatus = validationStatus
        }
    }
}

extension Bluesky.ComAtprotoSpaceApplyWritesCreateResult {
    public enum ValidationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case valid
        case unknown
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "valid": .valid
                case "unknown": .unknown
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .valid: "valid"
            case .unknown: "unknown"
            case .other(let value): value
            }
        }
    }
}
