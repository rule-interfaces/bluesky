public import Bluesky
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsSubjectView: Hashable, Sendable, JSON.Coded {
        public var type: Bluesky.ToolsOzoneModerationDefsSubjectView.TypeValue
        public var subject: String
        public var status: Bluesky.ToolsOzoneModerationDefsSubjectStatusView?
        public var repo: Bluesky.ToolsOzoneModerationDefsRepoViewDetail?
        public var profile: JSON?
        public var record: Bluesky.ToolsOzoneModerationDefsRecordViewDetail?

        public init(
            type: Bluesky.ToolsOzoneModerationDefsSubjectView.TypeValue,
            subject: String,
            status: Bluesky.ToolsOzoneModerationDefsSubjectStatusView? = nil,
            repo: Bluesky.ToolsOzoneModerationDefsRepoViewDetail? = nil,
            profile: JSON? = nil,
            record: Bluesky.ToolsOzoneModerationDefsRecordViewDetail? = nil
        ) {
            self.type = type
            self.subject = subject
            self.status = status
            self.repo = repo
            self.profile = profile
            self.record = record
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsSubjectView.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account": .account
            case "record": .record
            case "chat": .chat
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .account: "account"
        case .record: "record"
        case .chat: "chat"
        case .other(let value): value
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsSubjectView {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case account
        case record
        case chat
        case other(String)
    }
}
