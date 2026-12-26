public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyActorDefsVerificationState: Hashable, Sendable, JSON.Coded {
        public var verifications: [Bluesky.AppBskyActorDefsVerificationView]
        @Named("verifiedStatus")
        public var verifiedStatus: Bluesky.AppBskyActorDefsVerificationState.VerifiedStatus
        @Named("trustedVerifierStatus")
        public var trustedVerifierStatus: Bluesky.AppBskyActorDefsVerificationState.TrustedVerifierStatus

        public init(
            verifications: [Bluesky.AppBskyActorDefsVerificationView],
            verifiedStatus: Bluesky.AppBskyActorDefsVerificationState.VerifiedStatus,
            trustedVerifierStatus: Bluesky.AppBskyActorDefsVerificationState.TrustedVerifierStatus
        ) {
            self.verifications = verifications
            self.verifiedStatus = verifiedStatus
            self.trustedVerifierStatus = trustedVerifierStatus
        }
    }
}

extension Bluesky.AppBskyActorDefsVerificationState.VerifiedStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "valid": .valid
            case "invalid": .invalid
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .valid: "valid"
        case .invalid: "invalid"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Bluesky.AppBskyActorDefsVerificationState.TrustedVerifierStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "valid": .valid
            case "invalid": .invalid
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .valid: "valid"
        case .invalid: "invalid"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Bluesky.AppBskyActorDefsVerificationState {
    public enum VerifiedStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case valid
        case invalid
        case none
        case other(String)
    }
}

extension Bluesky.AppBskyActorDefsVerificationState {
    public enum TrustedVerifierStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case valid
        case invalid
        case none
        case other(String)
    }
}
