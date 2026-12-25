import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyActorDefsAdultContentPref: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var enabled: Bool

        public init(type: String, enabled: Bool) {
            self.type = type
            self.enabled = enabled
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyActorDefsContentLabelPref: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var label: String
        public var visibility: Bluesky.AppBskyActorDefsContentLabelPref.Visibility
        @Named("labelerDid")
        public var labelerDid: String?

        public init(type: String, label: String, visibility: Bluesky.AppBskyActorDefsContentLabelPref.Visibility, labelerDid: String? = nil) {
            self.type = type
            self.label = label
            self.visibility = visibility
            self.labelerDid = labelerDid
        }
    }
}

extension Bluesky.AppBskyActorDefsContentLabelPref {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case ignore
        case show
        case warn
        case hide
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "ignore": .ignore
                case "show": .show
                case "warn": .warn
                case "hide": .hide
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .ignore: "ignore"
            case .show: "show"
            case .warn: "warn"
            case .hide: "hide"
            case .other(let value): value
            }
        }
    }
}
