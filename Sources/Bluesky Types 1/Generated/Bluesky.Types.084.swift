public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoSpaceApplyWritesCreateResult: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ComAtprotoSpaceApplyWritesCreateResult.TypeValue
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        public var cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>
        @Named("validationStatus")
        public var validationStatus: Bluesky.ComAtprotoSpaceApplyWritesCreateResult.ValidationStatus?

        public init(
            uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
            cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>,
            validationStatus: Bluesky.ComAtprotoSpaceApplyWritesCreateResult.ValidationStatus? = nil
        ) {
            self.uri = uri
            self.cid = cid
            self.validationStatus = validationStatus
            self.type = .comAtprotoSpaceApplyWritesCreateResult
        }

        private init(
            type: Bluesky.ComAtprotoSpaceApplyWritesCreateResult.TypeValue,
            uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
            cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>,
            validationStatus: Bluesky.ComAtprotoSpaceApplyWritesCreateResult.ValidationStatus?
        ) {
            self.type = type
            self.uri = uri
            self.cid = cid
            self.validationStatus = validationStatus
        }
    }
}

extension Bluesky.ComAtprotoSpaceApplyWritesCreateResult.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ComAtprotoSpaceApplyWritesCreateResult.ValidationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "valid": .valid
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .valid: "valid"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Bluesky.ComAtprotoSpaceApplyWritesCreateResult {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case comAtprotoSpaceApplyWritesCreateResult = "com.atproto.space.applyWrites#createResult"
    }
}

extension Bluesky.ComAtprotoSpaceApplyWritesCreateResult {
    public enum ValidationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case valid
        case unknown
        case other(String)
    }
}
