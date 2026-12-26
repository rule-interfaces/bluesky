public import Bluesky
public import Bluesky_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyLabelerDefsLabelerPolicies: Hashable, Sendable, JSON.Coded {
        @Named("labelValues")
        public var labelValues: [Bluesky.AppBskyLabelerDefsLabelerPolicies.LabelValues]
        @Named("labelValueDefinitions")
        public var labelValueDefinitions: [Bluesky.ComAtprotoLabelDefsLabelValueDefinition]?

        public init(labelValues: [Bluesky.AppBskyLabelerDefsLabelerPolicies.LabelValues], labelValueDefinitions: [Bluesky.ComAtprotoLabelDefsLabelValueDefinition]? = nil) {
            self.labelValues = labelValues
            self.labelValueDefinitions = labelValueDefinitions
        }
    }
}

extension Bluesky.AppBskyLabelerDefsLabelerPolicies.LabelValues {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "!hide": .hide
            case "!warn": .warn
            case "!no-unauthenticated": .noUnauthenticated
            case "porn": .porn
            case "sexual": .sexual
            case "nudity": .nudity
            case "graphic-media": .graphicMedia
            case "bot": .bot
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hide: "!hide"
        case .warn: "!warn"
        case .noUnauthenticated: "!no-unauthenticated"
        case .porn: "porn"
        case .sexual: "sexual"
        case .nudity: "nudity"
        case .graphicMedia: "graphic-media"
        case .bot: "bot"
        case .other(let value): value
        }
    }
}

extension Bluesky.AppBskyLabelerDefsLabelerPolicies {
    public enum LabelValues: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hide
        case warn
        case noUnauthenticated
        case porn
        case sexual
        case nudity
        case graphicMedia
        case bot
        case other(String)
    }
}
