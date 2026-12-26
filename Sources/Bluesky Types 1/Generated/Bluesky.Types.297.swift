public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoLabelDefsLabelValueDefinition: Hashable, Sendable, JSON.Coded {
        public var identifier: String
        public var severity: Bluesky.ComAtprotoLabelDefsLabelValueDefinition.Severity
        public var blurs: Bluesky.ComAtprotoLabelDefsLabelValueDefinition.Blurs
        public var locales: [Bluesky.ComAtprotoLabelDefsLabelValueDefinitionStrings]
        @Named("defaultSetting")
        public var defaultSetting: Bluesky.ComAtprotoLabelDefsLabelValueDefinition.DefaultSetting?
        @Named("adultOnly")
        public var adultOnly: Bool?

        public init(
            identifier: String,
            severity: Bluesky.ComAtprotoLabelDefsLabelValueDefinition.Severity,
            blurs: Bluesky.ComAtprotoLabelDefsLabelValueDefinition.Blurs,
            locales: [Bluesky.ComAtprotoLabelDefsLabelValueDefinitionStrings],
            defaultSetting: Bluesky.ComAtprotoLabelDefsLabelValueDefinition.DefaultSetting? = nil,
            adultOnly: Bool? = nil
        ) {
            self.identifier = identifier
            self.severity = severity
            self.blurs = blurs
            self.locales = locales
            self.defaultSetting = defaultSetting
            self.adultOnly = adultOnly
        }
    }
}

extension Bluesky.ComAtprotoLabelDefsLabelValueDefinition.Severity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "inform": .inform
            case "alert": .alert
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inform: "inform"
        case .alert: "alert"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Bluesky.ComAtprotoLabelDefsLabelValueDefinition.Blurs {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "content": .content
            case "media": .media
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .content: "content"
        case .media: "media"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Bluesky.ComAtprotoLabelDefsLabelValueDefinition.DefaultSetting {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ignore": .ignore
            case "warn": .warn
            case "hide": .hide
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ignore: "ignore"
        case .warn: "warn"
        case .hide: "hide"
        case .other(let value): value
        }
    }
}

extension Bluesky.ComAtprotoLabelDefsLabelValueDefinition {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inform
        case alert
        case none
        case other(String)
    }
}

extension Bluesky.ComAtprotoLabelDefsLabelValueDefinition {
    public enum Blurs: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case content
        case media
        case none
        case other(String)
    }
}

extension Bluesky.ComAtprotoLabelDefsLabelValueDefinition {
    public enum DefaultSetting: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ignore
        case warn
        case hide
        case other(String)
    }
}
