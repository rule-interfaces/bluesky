public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoRepoApplyWritesCreateResult: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ComAtprotoRepoApplyWritesCreateResult.TypeValue
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        public var cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>
        @Named("validationStatus")
        public var validationStatus: Bluesky.ComAtprotoRepoApplyWritesCreateResult.ValidationStatus?

        public init(
            uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
            cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>,
            validationStatus: Bluesky.ComAtprotoRepoApplyWritesCreateResult.ValidationStatus? = nil
        ) {
            self.uri = uri
            self.cid = cid
            self.validationStatus = validationStatus
            self.type = .comAtprotoRepoApplyWritesCreateResult
        }

        private init(
            type: Bluesky.ComAtprotoRepoApplyWritesCreateResult.TypeValue,
            uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
            cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>,
            validationStatus: Bluesky.ComAtprotoRepoApplyWritesCreateResult.ValidationStatus?
        ) {
            self.type = type
            self.uri = uri
            self.cid = cid
            self.validationStatus = validationStatus
        }
    }
}

extension Bluesky.ComAtprotoRepoApplyWritesCreateResult.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ComAtprotoRepoApplyWritesCreateResult.ValidationStatus {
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

extension Bluesky.ComAtprotoRepoApplyWritesCreateResult {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case comAtprotoRepoApplyWritesCreateResult = "com.atproto.repo.applyWrites#createResult"
    }
}

extension Bluesky.ComAtprotoRepoApplyWritesCreateResult {
    public enum ValidationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case valid
        case unknown
        case other(String)
    }
}
