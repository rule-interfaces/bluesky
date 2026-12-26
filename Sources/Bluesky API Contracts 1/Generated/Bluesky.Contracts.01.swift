public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_Form
import Bluesky_AT_Protocol_JSON
public import Bluesky_Types
public import Bluesky_Types_1
public import Coder
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension BlueskyContracts1.App.Bsky {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Actor: Actor.Interface, Sendable {
        public protocol Interface {
            func getPreferences() async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Actor.Reply.GetPreferences
            func getProfile(_ query: BlueskyContracts1.App.Bsky.Actor.Request.GetProfileQuery) async throws(Bluesky.Failure) -> Bluesky.AppBskyActorDefsProfileViewDetailed
            func getProfiles(_ query: BlueskyContracts1.App.Bsky.Actor.Request.GetProfilesQuery) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Actor.Reply.GetProfiles
            func getSuggestions(_ query: BlueskyContracts1.App.Bsky.Actor.Request.GetSuggestionsQuery) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Actor.Reply.GetSuggestions
            func putPreferences(_ request: BlueskyContracts1.App.Bsky.Actor.Request.PutPreferences) async throws(Bluesky.Failure)
            func searchActors(_ query: BlueskyContracts1.App.Bsky.Actor.Request.SearchActorsQuery) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Actor.Reply.SearchActors
            func searchActorsTypeahead(
                _ query: BlueskyContracts1.App.Bsky.Actor.Request.SearchActorsTypeaheadQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Actor.Reply.SearchActorsTypeahead
        }
    }
}

extension BlueskyContracts1.App.Bsky.Actor: HTTP.Interface {}

extension BlueskyContracts1.App.Bsky.Actor.GetPreferences: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.actor.getPreferences"
    }
}

extension BlueskyContracts1.App.Bsky.Actor.GetProfile: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.actor.getProfile"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Actor.Request.GetProfileQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Actor.GetProfiles: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.actor.getProfiles"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Actor.Request.GetProfilesQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Actor.GetSuggestions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.actor.getSuggestions"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Actor.Request.GetSuggestionsQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Actor.PutPreferences: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/app.bsky.actor.putPreferences"
        HTTP.Body.json(BlueskyContracts1.App.Bsky.Actor.Request.PutPreferences.self)
    }
}

extension BlueskyContracts1.App.Bsky.Actor.SearchActors: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.actor.searchActors"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Actor.Request.SearchActorsQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Actor.SearchActorsTypeahead: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.actor.searchActorsTypeahead"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Actor.Request.SearchActorsTypeaheadQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Actor {
    public enum Request {}
}

extension BlueskyContracts1.App.Bsky.Actor.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetProfileQuery: Hashable, Sendable, Form.Coded {
        public var actor: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>

        public init(actor: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>) {
            self.actor = actor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Actor.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetProfilesQuery: Hashable, Sendable, Form.Coded {
        public var actors: [Coder::Coder.Text<Bluesky.ATProtocol.Identifier>]

        public init(actors: [Coder::Coder.Text<Bluesky.ATProtocol.Identifier>]) {
            self.actors = actors
        }
    }
}

extension BlueskyContracts1.App.Bsky.Actor.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetSuggestionsQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var cursor: String?

        public init(limit: Int64? = nil, cursor: String? = nil) {
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Actor.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutPreferences: Hashable, Sendable, JSON.Coded {
        public var preferences: [BlueskyContracts1.App.Bsky.Actor.Request.PutPreferences.Preferences]

        public init(preferences: [BlueskyContracts1.App.Bsky.Actor.Request.PutPreferences.Preferences]) {
            self.preferences = preferences
        }
    }
}

extension BlueskyContracts1.App.Bsky.Actor.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SearchActorsQuery: Hashable, Sendable, Form.Coded {
        public var term: String?
        public var q: String?
        public var limit: Int64?
        public var cursor: String?

        public init(term: String? = nil, q: String? = nil, limit: Int64? = nil, cursor: String? = nil) {
            self.term = term
            self.q = q
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Actor.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SearchActorsTypeaheadQuery: Hashable, Sendable, Form.Coded {
        public var term: String?
        public var q: String?
        public var limit: Int64?

        public init(term: String? = nil, q: String? = nil, limit: Int64? = nil) {
            self.term = term
            self.q = q
            self.limit = limit
        }
    }
}

extension BlueskyContracts1.App.Bsky.Actor {
    public enum Reply {}
}

extension BlueskyContracts1.App.Bsky.Actor.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPreferences: Hashable, Sendable, JSON.Coded {
        public var preferences: [BlueskyContracts1.App.Bsky.Actor.Reply.GetPreferences.Preferences]

        public init(preferences: [BlueskyContracts1.App.Bsky.Actor.Reply.GetPreferences.Preferences]) {
            self.preferences = preferences
        }
    }
}

extension BlueskyContracts1.App.Bsky.Actor.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetProfiles: Hashable, Sendable, JSON.Coded {
        public var profiles: [Bluesky.AppBskyActorDefsProfileViewDetailed]

        public init(profiles: [Bluesky.AppBskyActorDefsProfileViewDetailed]) {
            self.profiles = profiles
        }
    }
}

extension BlueskyContracts1.App.Bsky.Actor.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSuggestions: Hashable, Sendable, JSON.Coded {
        public var actors: [Bluesky.AppBskyActorDefsProfileView]
        public var cursor: String?
        @Named("recId")
        public var recId: Int64?
        @Named("recIdStr")
        public var recIdStr: String?

        public init(actors: [Bluesky.AppBskyActorDefsProfileView], cursor: String? = nil, recId: Int64? = nil, recIdStr: String? = nil) {
            self.actors = actors
            self.cursor = cursor
            self.recId = recId
            self.recIdStr = recIdStr
        }
    }
}

extension BlueskyContracts1.App.Bsky.Actor.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchActors: Hashable, Sendable, JSON.Coded {
        public var actors: [Bluesky.AppBskyActorDefsProfileView]
        public var cursor: String?

        public init(actors: [Bluesky.AppBskyActorDefsProfileView], cursor: String? = nil) {
            self.actors = actors
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Actor.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchActorsTypeahead: Hashable, Sendable, JSON.Coded {
        public var actors: [Bluesky.AppBskyActorDefsProfileViewBasic]

        public init(actors: [Bluesky.AppBskyActorDefsProfileViewBasic]) {
            self.actors = actors
        }
    }
}

extension BlueskyContracts1.App.Bsky.Actor.Reply.GetPreferences.Preferences {
    public static var coder: Bluesky.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["$type"] == .string("app.bsky.actor.defs#contentLabelPref") {
                    return .appBskyActorDefsContentLabelPref(try Bluesky.AppBskyActorDefsContentLabelPref.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.actor.defs#savedFeedsPref") {
                    return .appBskyActorDefsSavedFeedsPref(try Bluesky.AppBskyActorDefsSavedFeedsPref.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.actor.defs#adultContentPref") {
                    return .appBskyActorDefsAdultContentPref(try Bluesky.AppBskyActorDefsAdultContentPref.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.actor.defs#savedFeedsPrefV2") {
                    return .appBskyActorDefsSavedFeedsPrefV2(try Bluesky.AppBskyActorDefsSavedFeedsPrefV2.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.actor.defs#feedViewPref") {
                    return .appBskyActorDefsFeedViewPref(try Bluesky.AppBskyActorDefsFeedViewPref.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.actor.defs#interestsPref") {
                    return .appBskyActorDefsInterestsPref(try Bluesky.AppBskyActorDefsInterestsPref.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.actor.defs#mutedWordsPref") {
                    return .appBskyActorDefsMutedWordsPref(try Bluesky.AppBskyActorDefsMutedWordsPref.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.actor.defs#hiddenPostsPref") {
                    return .appBskyActorDefsHiddenPostsPref(try Bluesky.AppBskyActorDefsHiddenPostsPref.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.actor.defs#labelersPref") {
                    return .appBskyActorDefsLabelersPref(try Bluesky.AppBskyActorDefsLabelersPref.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.actor.defs#personalDetailsPref") {
                    return .appBskyActorDefsPersonalDetailsPref(try Bluesky.AppBskyActorDefsPersonalDetailsPref.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.actor.defs#declaredAgePref") {
                    return .appBskyActorDefsDeclaredAgePref(try Bluesky.AppBskyActorDefsDeclaredAgePref.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.actor.defs#threadViewPref") {
                    return .appBskyActorDefsThreadViewPref(try Bluesky.AppBskyActorDefsThreadViewPref.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.actor.defs#bskyAppStatePref") {
                    return .appBskyActorDefsBskyAppStatePref(try Bluesky.AppBskyActorDefsBskyAppStatePref.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.actor.defs#postInteractionSettingsPref") {
                    return .appBskyActorDefsPostInteractionSettingsPref(try Bluesky.AppBskyActorDefsPostInteractionSettingsPref.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.actor.defs#verificationPrefs") {
                    return .appBskyActorDefsVerificationPrefs(try Bluesky.AppBskyActorDefsVerificationPrefs.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.actor.defs#liveEventPreferences") {
                    return .appBskyActorDefsLiveEventPreferences(try Bluesky.AppBskyActorDefsLiveEventPreferences.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .appBskyActorDefsAdultContentPref(let value): try Bluesky.AppBskyActorDefsAdultContentPref.coder.json(value)
                case .appBskyActorDefsContentLabelPref(let value): try Bluesky.AppBskyActorDefsContentLabelPref.coder.json(value)
                case .appBskyActorDefsSavedFeedsPref(let value): try Bluesky.AppBskyActorDefsSavedFeedsPref.coder.json(value)
                case .appBskyActorDefsSavedFeedsPrefV2(let value): try Bluesky.AppBskyActorDefsSavedFeedsPrefV2.coder.json(value)
                case .appBskyActorDefsPersonalDetailsPref(let value): try Bluesky.AppBskyActorDefsPersonalDetailsPref.coder.json(value)
                case .appBskyActorDefsDeclaredAgePref(let value): try Bluesky.AppBskyActorDefsDeclaredAgePref.coder.json(value)
                case .appBskyActorDefsFeedViewPref(let value): try Bluesky.AppBskyActorDefsFeedViewPref.coder.json(value)
                case .appBskyActorDefsThreadViewPref(let value): try Bluesky.AppBskyActorDefsThreadViewPref.coder.json(value)
                case .appBskyActorDefsInterestsPref(let value): try Bluesky.AppBskyActorDefsInterestsPref.coder.json(value)
                case .appBskyActorDefsMutedWordsPref(let value): try Bluesky.AppBskyActorDefsMutedWordsPref.coder.json(value)
                case .appBskyActorDefsHiddenPostsPref(let value): try Bluesky.AppBskyActorDefsHiddenPostsPref.coder.json(value)
                case .appBskyActorDefsBskyAppStatePref(let value): try Bluesky.AppBskyActorDefsBskyAppStatePref.coder.json(value)
                case .appBskyActorDefsLabelersPref(let value): try Bluesky.AppBskyActorDefsLabelersPref.coder.json(value)
                case .appBskyActorDefsPostInteractionSettingsPref(let value): try Bluesky.AppBskyActorDefsPostInteractionSettingsPref.coder.json(value)
                case .appBskyActorDefsVerificationPrefs(let value): try Bluesky.AppBskyActorDefsVerificationPrefs.coder.json(value)
                case .appBskyActorDefsLiveEventPreferences(let value): try Bluesky.AppBskyActorDefsLiveEventPreferences.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension BlueskyContracts1.App.Bsky.Actor.Reply.GetPreferences {
    public enum Preferences: Hashable, Sendable, JSON.Coded {
        indirect case appBskyActorDefsAdultContentPref(Bluesky.AppBskyActorDefsAdultContentPref)
        indirect case appBskyActorDefsContentLabelPref(Bluesky.AppBskyActorDefsContentLabelPref)
        indirect case appBskyActorDefsSavedFeedsPref(Bluesky.AppBskyActorDefsSavedFeedsPref)
        indirect case appBskyActorDefsSavedFeedsPrefV2(Bluesky.AppBskyActorDefsSavedFeedsPrefV2)
        indirect case appBskyActorDefsPersonalDetailsPref(Bluesky.AppBskyActorDefsPersonalDetailsPref)
        indirect case appBskyActorDefsDeclaredAgePref(Bluesky.AppBskyActorDefsDeclaredAgePref)
        indirect case appBskyActorDefsFeedViewPref(Bluesky.AppBskyActorDefsFeedViewPref)
        indirect case appBskyActorDefsThreadViewPref(Bluesky.AppBskyActorDefsThreadViewPref)
        indirect case appBskyActorDefsInterestsPref(Bluesky.AppBskyActorDefsInterestsPref)
        indirect case appBskyActorDefsMutedWordsPref(Bluesky.AppBskyActorDefsMutedWordsPref)
        indirect case appBskyActorDefsHiddenPostsPref(Bluesky.AppBskyActorDefsHiddenPostsPref)
        indirect case appBskyActorDefsBskyAppStatePref(Bluesky.AppBskyActorDefsBskyAppStatePref)
        indirect case appBskyActorDefsLabelersPref(Bluesky.AppBskyActorDefsLabelersPref)
        indirect case appBskyActorDefsPostInteractionSettingsPref(Bluesky.AppBskyActorDefsPostInteractionSettingsPref)
        indirect case appBskyActorDefsVerificationPrefs(Bluesky.AppBskyActorDefsVerificationPrefs)
        indirect case appBskyActorDefsLiveEventPreferences(Bluesky.AppBskyActorDefsLiveEventPreferences)
        case other(JSON)
    }
}

extension BlueskyContracts1.App.Bsky.Actor.Request.PutPreferences.Preferences {
    public static var coder: Bluesky.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["$type"] == .string("app.bsky.actor.defs#contentLabelPref") {
                    return .appBskyActorDefsContentLabelPref(try Bluesky.AppBskyActorDefsContentLabelPref.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.actor.defs#savedFeedsPref") {
                    return .appBskyActorDefsSavedFeedsPref(try Bluesky.AppBskyActorDefsSavedFeedsPref.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.actor.defs#adultContentPref") {
                    return .appBskyActorDefsAdultContentPref(try Bluesky.AppBskyActorDefsAdultContentPref.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.actor.defs#savedFeedsPrefV2") {
                    return .appBskyActorDefsSavedFeedsPrefV2(try Bluesky.AppBskyActorDefsSavedFeedsPrefV2.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.actor.defs#feedViewPref") {
                    return .appBskyActorDefsFeedViewPref(try Bluesky.AppBskyActorDefsFeedViewPref.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.actor.defs#interestsPref") {
                    return .appBskyActorDefsInterestsPref(try Bluesky.AppBskyActorDefsInterestsPref.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.actor.defs#mutedWordsPref") {
                    return .appBskyActorDefsMutedWordsPref(try Bluesky.AppBskyActorDefsMutedWordsPref.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.actor.defs#hiddenPostsPref") {
                    return .appBskyActorDefsHiddenPostsPref(try Bluesky.AppBskyActorDefsHiddenPostsPref.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.actor.defs#labelersPref") {
                    return .appBskyActorDefsLabelersPref(try Bluesky.AppBskyActorDefsLabelersPref.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.actor.defs#personalDetailsPref") {
                    return .appBskyActorDefsPersonalDetailsPref(try Bluesky.AppBskyActorDefsPersonalDetailsPref.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.actor.defs#declaredAgePref") {
                    return .appBskyActorDefsDeclaredAgePref(try Bluesky.AppBskyActorDefsDeclaredAgePref.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.actor.defs#threadViewPref") {
                    return .appBskyActorDefsThreadViewPref(try Bluesky.AppBskyActorDefsThreadViewPref.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.actor.defs#bskyAppStatePref") {
                    return .appBskyActorDefsBskyAppStatePref(try Bluesky.AppBskyActorDefsBskyAppStatePref.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.actor.defs#postInteractionSettingsPref") {
                    return .appBskyActorDefsPostInteractionSettingsPref(try Bluesky.AppBskyActorDefsPostInteractionSettingsPref.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.actor.defs#verificationPrefs") {
                    return .appBskyActorDefsVerificationPrefs(try Bluesky.AppBskyActorDefsVerificationPrefs.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.actor.defs#liveEventPreferences") {
                    return .appBskyActorDefsLiveEventPreferences(try Bluesky.AppBskyActorDefsLiveEventPreferences.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .appBskyActorDefsAdultContentPref(let value): try Bluesky.AppBskyActorDefsAdultContentPref.coder.json(value)
                case .appBskyActorDefsContentLabelPref(let value): try Bluesky.AppBskyActorDefsContentLabelPref.coder.json(value)
                case .appBskyActorDefsSavedFeedsPref(let value): try Bluesky.AppBskyActorDefsSavedFeedsPref.coder.json(value)
                case .appBskyActorDefsSavedFeedsPrefV2(let value): try Bluesky.AppBskyActorDefsSavedFeedsPrefV2.coder.json(value)
                case .appBskyActorDefsPersonalDetailsPref(let value): try Bluesky.AppBskyActorDefsPersonalDetailsPref.coder.json(value)
                case .appBskyActorDefsDeclaredAgePref(let value): try Bluesky.AppBskyActorDefsDeclaredAgePref.coder.json(value)
                case .appBskyActorDefsFeedViewPref(let value): try Bluesky.AppBskyActorDefsFeedViewPref.coder.json(value)
                case .appBskyActorDefsThreadViewPref(let value): try Bluesky.AppBskyActorDefsThreadViewPref.coder.json(value)
                case .appBskyActorDefsInterestsPref(let value): try Bluesky.AppBskyActorDefsInterestsPref.coder.json(value)
                case .appBskyActorDefsMutedWordsPref(let value): try Bluesky.AppBskyActorDefsMutedWordsPref.coder.json(value)
                case .appBskyActorDefsHiddenPostsPref(let value): try Bluesky.AppBskyActorDefsHiddenPostsPref.coder.json(value)
                case .appBskyActorDefsBskyAppStatePref(let value): try Bluesky.AppBskyActorDefsBskyAppStatePref.coder.json(value)
                case .appBskyActorDefsLabelersPref(let value): try Bluesky.AppBskyActorDefsLabelersPref.coder.json(value)
                case .appBskyActorDefsPostInteractionSettingsPref(let value): try Bluesky.AppBskyActorDefsPostInteractionSettingsPref.coder.json(value)
                case .appBskyActorDefsVerificationPrefs(let value): try Bluesky.AppBskyActorDefsVerificationPrefs.coder.json(value)
                case .appBskyActorDefsLiveEventPreferences(let value): try Bluesky.AppBskyActorDefsLiveEventPreferences.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension BlueskyContracts1.App.Bsky.Actor.Request.PutPreferences {
    public enum Preferences: Hashable, Sendable, JSON.Coded {
        indirect case appBskyActorDefsAdultContentPref(Bluesky.AppBskyActorDefsAdultContentPref)
        indirect case appBskyActorDefsContentLabelPref(Bluesky.AppBskyActorDefsContentLabelPref)
        indirect case appBskyActorDefsSavedFeedsPref(Bluesky.AppBskyActorDefsSavedFeedsPref)
        indirect case appBskyActorDefsSavedFeedsPrefV2(Bluesky.AppBskyActorDefsSavedFeedsPrefV2)
        indirect case appBskyActorDefsPersonalDetailsPref(Bluesky.AppBskyActorDefsPersonalDetailsPref)
        indirect case appBskyActorDefsDeclaredAgePref(Bluesky.AppBskyActorDefsDeclaredAgePref)
        indirect case appBskyActorDefsFeedViewPref(Bluesky.AppBskyActorDefsFeedViewPref)
        indirect case appBskyActorDefsThreadViewPref(Bluesky.AppBskyActorDefsThreadViewPref)
        indirect case appBskyActorDefsInterestsPref(Bluesky.AppBskyActorDefsInterestsPref)
        indirect case appBskyActorDefsMutedWordsPref(Bluesky.AppBskyActorDefsMutedWordsPref)
        indirect case appBskyActorDefsHiddenPostsPref(Bluesky.AppBskyActorDefsHiddenPostsPref)
        indirect case appBskyActorDefsBskyAppStatePref(Bluesky.AppBskyActorDefsBskyAppStatePref)
        indirect case appBskyActorDefsLabelersPref(Bluesky.AppBskyActorDefsLabelersPref)
        indirect case appBskyActorDefsPostInteractionSettingsPref(Bluesky.AppBskyActorDefsPostInteractionSettingsPref)
        indirect case appBskyActorDefsVerificationPrefs(Bluesky.AppBskyActorDefsVerificationPrefs)
        indirect case appBskyActorDefsLiveEventPreferences(Bluesky.AppBskyActorDefsLiveEventPreferences)
        case other(JSON)
    }
}
