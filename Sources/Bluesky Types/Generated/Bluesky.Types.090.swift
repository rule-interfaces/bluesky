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
    public struct ToolsOzoneInboxDefsNotification: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var reason: Bluesky.ToolsOzoneInboxDefsNotification.Reason
        public var target: Bluesky.ToolsOzoneInboxDefsNotification.Target
        @Named("isRead")
        public var isRead: Bool
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            id: Int64,
            reason: Bluesky.ToolsOzoneInboxDefsNotification.Reason,
            target: Bluesky.ToolsOzoneInboxDefsNotification.Target,
            isRead: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.id = id
            self.reason = reason
            self.target = target
            self.isRead = isRead
            self.createdAt = createdAt
        }
    }
}

extension Bluesky.ToolsOzoneInboxDefsNotification.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "reportResolved": .reportResolved
            case "reportReopened": .reportReopened
            case "actionTaken": .actionTaken
            case "actionReversed": .actionReversed
            case "appealResolved": .appealResolved
            case "standingChanged": .standingChanged
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .reportResolved: "reportResolved"
        case .reportReopened: "reportReopened"
        case .actionTaken: "actionTaken"
        case .actionReversed: "actionReversed"
        case .appealResolved: "appealResolved"
        case .standingChanged: "standingChanged"
        case .other(let value): value
        }
    }
}

extension Bluesky.ToolsOzoneInboxDefsNotification.Target {
    public static var coder: Bluesky.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["$type"] == .string("tools.ozone.inbox.defs#reportRef") {
                    return .toolsOzoneInboxDefsReportRef(try Bluesky.ToolsOzoneInboxDefsReportRef.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("tools.ozone.inbox.defs#subjectRef") {
                    return .toolsOzoneInboxDefsSubjectRef(try Bluesky.ToolsOzoneInboxDefsSubjectRef.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("tools.ozone.inbox.defs#standingRef") {
                    return .toolsOzoneInboxDefsStandingRef(try Bluesky.ToolsOzoneInboxDefsStandingRef.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .toolsOzoneInboxDefsReportRef(let value): try Bluesky.ToolsOzoneInboxDefsReportRef.coder.json(value)
                case .toolsOzoneInboxDefsSubjectRef(let value): try Bluesky.ToolsOzoneInboxDefsSubjectRef.coder.json(value)
                case .toolsOzoneInboxDefsStandingRef(let value): try Bluesky.ToolsOzoneInboxDefsStandingRef.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Bluesky.ToolsOzoneInboxDefsNotification {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reportResolved
        case reportReopened
        case actionTaken
        case actionReversed
        case appealResolved
        case standingChanged
        case other(String)
    }
}

extension Bluesky.ToolsOzoneInboxDefsNotification {
    public enum Target: Hashable, Sendable, JSON.Coded {
        indirect case toolsOzoneInboxDefsReportRef(Bluesky.ToolsOzoneInboxDefsReportRef)
        indirect case toolsOzoneInboxDefsSubjectRef(Bluesky.ToolsOzoneInboxDefsSubjectRef)
        indirect case toolsOzoneInboxDefsStandingRef(Bluesky.ToolsOzoneInboxDefsStandingRef)
        case other(JSON)
    }
}
