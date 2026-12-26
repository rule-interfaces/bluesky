public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyAgeassuranceDefsConfigRegion: Hashable, Sendable, JSON.Coded {
        @Named("countryCode")
        public var countryCode: String
        @Named("minAccessAge")
        public var minAccessAge: Int64
        public var rules: [Bluesky.AppBskyAgeassuranceDefsConfigRegion.Rules]
        public var platforms: [Bluesky.AppBskyAgeassuranceDefsConfigRegion.Platforms]?
        @Named("regionCode")
        public var regionCode: String?
        @Named("additionalVerificationMethods")
        public var additionalVerificationMethods: [String]?

        public init(
            countryCode: String,
            minAccessAge: Int64,
            rules: [Bluesky.AppBskyAgeassuranceDefsConfigRegion.Rules],
            platforms: [Bluesky.AppBskyAgeassuranceDefsConfigRegion.Platforms]? = nil,
            regionCode: String? = nil,
            additionalVerificationMethods: [String]? = nil
        ) {
            self.countryCode = countryCode
            self.minAccessAge = minAccessAge
            self.rules = rules
            self.platforms = platforms
            self.regionCode = regionCode
            self.additionalVerificationMethods = additionalVerificationMethods
        }
    }
}

extension Bluesky.AppBskyAgeassuranceDefsConfigRegion.Platforms {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "web": .web
            case "ios": .ios
            case "android": .android
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .web: "web"
        case .ios: "ios"
        case .android: "android"
        case .other(let value): value
        }
    }
}

extension Bluesky.AppBskyAgeassuranceDefsConfigRegion.Rules {
    public static var coder: Bluesky.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["$type"] == .string("app.bsky.ageassurance.defs#configRegionRuleIfDeclaredOverAge") {
                    return .appBskyAgeassuranceDefsConfigRegionRuleIfDeclaredOverAge(try Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfDeclaredOverAge.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.ageassurance.defs#configRegionRuleIfDeclaredUnderAge") {
                    return .appBskyAgeassuranceDefsConfigRegionRuleIfDeclaredUnderAge(try Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfDeclaredUnderAge.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.ageassurance.defs#configRegionRuleIfAssuredOverAge") {
                    return .appBskyAgeassuranceDefsConfigRegionRuleIfAssuredOverAge(try Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfAssuredOverAge.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.ageassurance.defs#configRegionRuleIfAssuredUnderAge") {
                    return .appBskyAgeassuranceDefsConfigRegionRuleIfAssuredUnderAge(try Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfAssuredUnderAge.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.ageassurance.defs#configRegionRuleIfAccountNewerThan") {
                    return .appBskyAgeassuranceDefsConfigRegionRuleIfAccountNewerThan(try Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfAccountNewerThan.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.ageassurance.defs#configRegionRuleIfAccountOlderThan") {
                    return .appBskyAgeassuranceDefsConfigRegionRuleIfAccountOlderThan(try Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfAccountOlderThan.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.ageassurance.defs#configRegionRuleDefault") {
                    return .appBskyAgeassuranceDefsConfigRegionRuleDefault(try Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleDefault.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .appBskyAgeassuranceDefsConfigRegionRuleDefault(let value): try Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleDefault.coder.json(value)
                case .appBskyAgeassuranceDefsConfigRegionRuleIfDeclaredOverAge(let value): try Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfDeclaredOverAge.coder.json(value)
                case .appBskyAgeassuranceDefsConfigRegionRuleIfDeclaredUnderAge(let value): try Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfDeclaredUnderAge.coder.json(value)
                case .appBskyAgeassuranceDefsConfigRegionRuleIfAssuredOverAge(let value): try Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfAssuredOverAge.coder.json(value)
                case .appBskyAgeassuranceDefsConfigRegionRuleIfAssuredUnderAge(let value): try Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfAssuredUnderAge.coder.json(value)
                case .appBskyAgeassuranceDefsConfigRegionRuleIfAccountNewerThan(let value): try Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfAccountNewerThan.coder.json(value)
                case .appBskyAgeassuranceDefsConfigRegionRuleIfAccountOlderThan(let value): try Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfAccountOlderThan.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Bluesky.AppBskyAgeassuranceDefsConfigRegion {
    public enum Platforms: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case web
        case ios
        case android
        case other(String)
    }
}

extension Bluesky.AppBskyAgeassuranceDefsConfigRegion {
    public enum Rules: Hashable, Sendable, JSON.Coded {
        indirect case appBskyAgeassuranceDefsConfigRegionRuleDefault(Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleDefault)
        indirect case appBskyAgeassuranceDefsConfigRegionRuleIfDeclaredOverAge(Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfDeclaredOverAge)
        indirect case appBskyAgeassuranceDefsConfigRegionRuleIfDeclaredUnderAge(Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfDeclaredUnderAge)
        indirect case appBskyAgeassuranceDefsConfigRegionRuleIfAssuredOverAge(Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfAssuredOverAge)
        indirect case appBskyAgeassuranceDefsConfigRegionRuleIfAssuredUnderAge(Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfAssuredUnderAge)
        indirect case appBskyAgeassuranceDefsConfigRegionRuleIfAccountNewerThan(Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfAccountNewerThan)
        indirect case appBskyAgeassuranceDefsConfigRegionRuleIfAccountOlderThan(Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfAccountOlderThan)
        case other(JSON)
    }
}
