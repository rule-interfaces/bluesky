public import Bluesky
public import Bluesky_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneInboxDefsActionView: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var type: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var scope: Bluesky.ToolsOzoneInboxDefsActionView.Scope?
        @Named("reversedAt")
        public var reversedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("expiresAt")
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var labels: [String]?
        public var policies: [Bluesky.ToolsOzoneInboxDefsPolicyView]?

        public init(
            id: Int64,
            type: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            scope: Bluesky.ToolsOzoneInboxDefsActionView.Scope? = nil,
            reversedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            labels: [String]? = nil,
            policies: [Bluesky.ToolsOzoneInboxDefsPolicyView]? = nil
        ) {
            self.id = id
            self.type = type
            self.createdAt = createdAt
            self.scope = scope
            self.reversedAt = reversedAt
            self.expiresAt = expiresAt
            self.labels = labels
            self.policies = policies
        }
    }
}

extension Bluesky.ToolsOzoneInboxDefsActionView.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "network": .network
            case "app": .app
            case "labelOnly": .labelOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .network: "network"
        case .app: "app"
        case .labelOnly: "labelOnly"
        case .other(let value): value
        }
    }
}

extension Bluesky.ToolsOzoneInboxDefsActionView {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case network
        case app
        case labelOnly
        case other(String)
    }
}
