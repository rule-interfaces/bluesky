public import Bluesky
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneServerGetCapabilitiesNotificationConfig: Hashable, Sendable, JSON.Coded {
        public var channels: [Bluesky.ToolsOzoneServerGetCapabilitiesNotificationConfig.Channels]

        public init(channels: [Bluesky.ToolsOzoneServerGetCapabilitiesNotificationConfig.Channels]) {
            self.channels = channels
        }
    }
}

extension Bluesky.ToolsOzoneServerGetCapabilitiesNotificationConfig.Channels {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "inApp": .inApp
            case "push": .push
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inApp: "inApp"
        case .push: "push"
        case .other(let value): value
        }
    }
}

extension Bluesky.ToolsOzoneServerGetCapabilitiesNotificationConfig {
    public enum Channels: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inApp
        case push
        case other(String)
    }
}
