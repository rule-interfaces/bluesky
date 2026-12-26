public import Bluesky
public import Bluesky_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyEmbedRecordViewMember: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyEmbedRecordViewMember.TypeValue
        public var record: Bluesky.AppBskyEmbedRecordViewMember.Record

        public init(record: Bluesky.AppBskyEmbedRecordViewMember.Record) {
            self.record = record
            self.type = .appBskyEmbedRecordView
        }

        private init(type: Bluesky.AppBskyEmbedRecordViewMember.TypeValue, record: Bluesky.AppBskyEmbedRecordViewMember.Record) {
            self.type = type
            self.record = record
        }
    }
}

extension Bluesky.AppBskyEmbedRecordViewMember.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyEmbedRecordViewMember.Record {
    public static var coder: Bluesky.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["$type"] == .string("app.bsky.embed.record#viewBlocked") && json["blocked"] == .bool(true) {
                    return .appBskyEmbedRecordViewBlocked(try Bluesky.AppBskyEmbedRecordViewBlocked.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.embed.record#viewNotFound") && json["notFound"] == .bool(true) {
                    return .appBskyEmbedRecordViewNotFound(try Bluesky.AppBskyEmbedRecordViewNotFound.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.embed.record#viewDetached") && json["detached"] == .bool(true) {
                    return .appBskyEmbedRecordViewDetached(try Bluesky.AppBskyEmbedRecordViewDetached.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.feed.defs#generatorView") {
                    return .appBskyFeedDefsGeneratorViewMember(try Bluesky.AppBskyFeedDefsGeneratorViewMember.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.graph.defs#listView") {
                    return .appBskyGraphDefsListViewMember(try Bluesky.AppBskyGraphDefsListViewMember.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.embed.record#viewRecord") {
                    return .appBskyEmbedRecordViewRecord(try Bluesky.AppBskyEmbedRecordViewRecord.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.graph.defs#starterPackViewBasic") {
                    return .appBskyGraphDefsStarterPackViewBasicMember(try Bluesky.AppBskyGraphDefsStarterPackViewBasicMember.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.labeler.defs#labelerView") {
                    return .appBskyLabelerDefsLabelerView(try Bluesky.AppBskyLabelerDefsLabelerView.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .appBskyEmbedRecordViewRecord(let value): try Bluesky.AppBskyEmbedRecordViewRecord.coder.json(value)
                case .appBskyEmbedRecordViewNotFound(let value): try Bluesky.AppBskyEmbedRecordViewNotFound.coder.json(value)
                case .appBskyEmbedRecordViewBlocked(let value): try Bluesky.AppBskyEmbedRecordViewBlocked.coder.json(value)
                case .appBskyEmbedRecordViewDetached(let value): try Bluesky.AppBskyEmbedRecordViewDetached.coder.json(value)
                case .appBskyFeedDefsGeneratorViewMember(let value): try Bluesky.AppBskyFeedDefsGeneratorViewMember.coder.json(value)
                case .appBskyGraphDefsListViewMember(let value): try Bluesky.AppBskyGraphDefsListViewMember.coder.json(value)
                case .appBskyLabelerDefsLabelerView(let value): try Bluesky.AppBskyLabelerDefsLabelerView.coder.json(value)
                case .appBskyGraphDefsStarterPackViewBasicMember(let value): try Bluesky.AppBskyGraphDefsStarterPackViewBasicMember.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Bluesky.AppBskyEmbedRecordViewMember {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyEmbedRecordView = "app.bsky.embed.record#view"
    }
}

extension Bluesky.AppBskyEmbedRecordViewMember {
    public enum Record: Hashable, Sendable, JSON.Coded {
        indirect case appBskyEmbedRecordViewRecord(Bluesky.AppBskyEmbedRecordViewRecord)
        indirect case appBskyEmbedRecordViewNotFound(Bluesky.AppBskyEmbedRecordViewNotFound)
        indirect case appBskyEmbedRecordViewBlocked(Bluesky.AppBskyEmbedRecordViewBlocked)
        indirect case appBskyEmbedRecordViewDetached(Bluesky.AppBskyEmbedRecordViewDetached)
        indirect case appBskyFeedDefsGeneratorViewMember(Bluesky.AppBskyFeedDefsGeneratorViewMember)
        indirect case appBskyGraphDefsListViewMember(Bluesky.AppBskyGraphDefsListViewMember)
        indirect case appBskyLabelerDefsLabelerView(Bluesky.AppBskyLabelerDefsLabelerView)
        indirect case appBskyGraphDefsStarterPackViewBasicMember(Bluesky.AppBskyGraphDefsStarterPackViewBasicMember)
        case other(JSON)
    }
}
