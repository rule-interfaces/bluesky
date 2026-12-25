import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneInboxDefsActionView: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var type: String
        @Named("createdAt")
        public var createdAt: String
        public var scope: Bluesky.ToolsOzoneInboxDefsActionView.Scope?
        @Named("reversedAt")
        public var reversedAt: String?
        @Named("expiresAt")
        public var expiresAt: String?
        public var labels: [String]?
        public var policies: [Bluesky.ToolsOzoneInboxDefsPolicyView]?

        public init(
            id: Int64,
            type: String,
            createdAt: String,
            scope: Bluesky.ToolsOzoneInboxDefsActionView.Scope? = nil,
            reversedAt: String? = nil,
            expiresAt: String? = nil,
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

extension Bluesky.ToolsOzoneInboxDefsActionView {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case network
        case app
        case labelOnly
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "network": .network
                case "app": .app
                case "labelOnly": .labelOnly
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .network: "network"
            case .app: "app"
            case .labelOnly: "labelOnly"
            case .other(let value): value
            }
        }
    }
}
