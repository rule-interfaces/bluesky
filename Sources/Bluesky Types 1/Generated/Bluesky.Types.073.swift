public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoRepoApplyWritesUpdateResult: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ComAtprotoRepoApplyWritesUpdateResult.TypeValue
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        public var cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>
        @Named("validationStatus")
        public var validationStatus: Bluesky.ComAtprotoRepoApplyWritesUpdateResult.ValidationStatus?

        public init(
            uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
            cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>,
            validationStatus: Bluesky.ComAtprotoRepoApplyWritesUpdateResult.ValidationStatus? = nil
        ) {
            self.uri = uri
            self.cid = cid
            self.validationStatus = validationStatus
            self.type = .comAtprotoRepoApplyWritesUpdateResult
        }

        private init(
            type: Bluesky.ComAtprotoRepoApplyWritesUpdateResult.TypeValue,
            uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
            cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>,
            validationStatus: Bluesky.ComAtprotoRepoApplyWritesUpdateResult.ValidationStatus?
        ) {
            self.type = type
            self.uri = uri
            self.cid = cid
            self.validationStatus = validationStatus
        }
    }
}

extension Bluesky.ComAtprotoRepoApplyWritesUpdateResult.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ComAtprotoRepoApplyWritesUpdateResult.ValidationStatus {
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

extension Bluesky.ComAtprotoRepoApplyWritesUpdateResult {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case comAtprotoRepoApplyWritesUpdateResult = "com.atproto.repo.applyWrites#updateResult"
    }
}

extension Bluesky.ComAtprotoRepoApplyWritesUpdateResult {
    public enum ValidationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case valid
        case unknown
        case other(String)
    }
}
