public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoSpaceApplyWritesUpdateResult: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ComAtprotoSpaceApplyWritesUpdateResult.TypeValue
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        public var cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>
        @Named("validationStatus")
        public var validationStatus: Bluesky.ComAtprotoSpaceApplyWritesUpdateResult.ValidationStatus?

        public init(
            uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
            cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>,
            validationStatus: Bluesky.ComAtprotoSpaceApplyWritesUpdateResult.ValidationStatus? = nil
        ) {
            self.uri = uri
            self.cid = cid
            self.validationStatus = validationStatus
            self.type = .comAtprotoSpaceApplyWritesUpdateResult
        }

        private init(
            type: Bluesky.ComAtprotoSpaceApplyWritesUpdateResult.TypeValue,
            uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
            cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>,
            validationStatus: Bluesky.ComAtprotoSpaceApplyWritesUpdateResult.ValidationStatus?
        ) {
            self.type = type
            self.uri = uri
            self.cid = cid
            self.validationStatus = validationStatus
        }
    }
}

extension Bluesky.ComAtprotoSpaceApplyWritesUpdateResult.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ComAtprotoSpaceApplyWritesUpdateResult.ValidationStatus {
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

extension Bluesky.ComAtprotoSpaceApplyWritesUpdateResult {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case comAtprotoSpaceApplyWritesUpdateResult = "com.atproto.space.applyWrites#updateResult"
    }
}

extension Bluesky.ComAtprotoSpaceApplyWritesUpdateResult {
    public enum ValidationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case valid
        case unknown
        case other(String)
    }
}
