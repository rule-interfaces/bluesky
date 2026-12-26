public import Bluesky
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneHostingGetAccountHistoryEvent: Hashable, Sendable, JSON.Coded {
        public var details: Bluesky.ToolsOzoneHostingGetAccountHistoryEvent.Details
        @Named("createdBy")
        public var createdBy: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(details: Bluesky.ToolsOzoneHostingGetAccountHistoryEvent.Details, createdBy: String, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.details = details
            self.createdBy = createdBy
            self.createdAt = createdAt
        }
    }
}

extension Bluesky.ToolsOzoneHostingGetAccountHistoryEvent.Details {
    public static var coder: Bluesky.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["$type"] == .string("tools.ozone.hosting.getAccountHistory#emailUpdated") {
                    return .toolsOzoneHostingGetAccountHistoryEmailUpdated(try Bluesky.ToolsOzoneHostingGetAccountHistoryEmailUpdated.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("tools.ozone.hosting.getAccountHistory#emailConfirmed") {
                    return .toolsOzoneHostingGetAccountHistoryEmailConfirmed(try Bluesky.ToolsOzoneHostingGetAccountHistoryEmailConfirmed.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("tools.ozone.hosting.getAccountHistory#handleUpdated") {
                    return .toolsOzoneHostingGetAccountHistoryHandleUpdated(try Bluesky.ToolsOzoneHostingGetAccountHistoryHandleUpdated.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("tools.ozone.hosting.getAccountHistory#accountCreated") {
                    return .toolsOzoneHostingGetAccountHistoryAccountCreated(try Bluesky.ToolsOzoneHostingGetAccountHistoryAccountCreated.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("tools.ozone.hosting.getAccountHistory#passwordUpdated") {
                    return .toolsOzoneHostingGetAccountHistoryPasswordUpdated(try Bluesky.ToolsOzoneHostingGetAccountHistoryPasswordUpdated.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .toolsOzoneHostingGetAccountHistoryAccountCreated(let value): try Bluesky.ToolsOzoneHostingGetAccountHistoryAccountCreated.coder.json(value)
                case .toolsOzoneHostingGetAccountHistoryEmailUpdated(let value): try Bluesky.ToolsOzoneHostingGetAccountHistoryEmailUpdated.coder.json(value)
                case .toolsOzoneHostingGetAccountHistoryEmailConfirmed(let value): try Bluesky.ToolsOzoneHostingGetAccountHistoryEmailConfirmed.coder.json(value)
                case .toolsOzoneHostingGetAccountHistoryPasswordUpdated(let value): try Bluesky.ToolsOzoneHostingGetAccountHistoryPasswordUpdated.coder.json(value)
                case .toolsOzoneHostingGetAccountHistoryHandleUpdated(let value): try Bluesky.ToolsOzoneHostingGetAccountHistoryHandleUpdated.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Bluesky.ToolsOzoneHostingGetAccountHistoryEvent {
    public enum Details: Hashable, Sendable, JSON.Coded {
        indirect case toolsOzoneHostingGetAccountHistoryAccountCreated(Bluesky.ToolsOzoneHostingGetAccountHistoryAccountCreated)
        indirect case toolsOzoneHostingGetAccountHistoryEmailUpdated(Bluesky.ToolsOzoneHostingGetAccountHistoryEmailUpdated)
        indirect case toolsOzoneHostingGetAccountHistoryEmailConfirmed(Bluesky.ToolsOzoneHostingGetAccountHistoryEmailConfirmed)
        indirect case toolsOzoneHostingGetAccountHistoryPasswordUpdated(Bluesky.ToolsOzoneHostingGetAccountHistoryPasswordUpdated)
        indirect case toolsOzoneHostingGetAccountHistoryHandleUpdated(Bluesky.ToolsOzoneHostingGetAccountHistoryHandleUpdated)
        case other(JSON)
    }
}
