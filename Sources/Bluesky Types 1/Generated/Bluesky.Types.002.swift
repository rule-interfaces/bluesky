public import Bluesky
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros
public import W3C_DID
import W3C_DID_JSON

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyActorDefsContentLabelPref: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyActorDefsContentLabelPref.TypeValue
        public var label: String
        public var visibility: Bluesky.AppBskyActorDefsContentLabelPref.Visibility
        @Named("labelerDid")
        public var labelerDid: Coder::Coder.Text<W3C.DID>?

        public init(label: String, visibility: Bluesky.AppBskyActorDefsContentLabelPref.Visibility, labelerDid: Coder::Coder.Text<W3C.DID>? = nil) {
            self.label = label
            self.visibility = visibility
            self.labelerDid = labelerDid
            self.type = .appBskyActorDefsContentLabelPref
        }

        private init(
            type: Bluesky.AppBskyActorDefsContentLabelPref.TypeValue,
            label: String,
            visibility: Bluesky.AppBskyActorDefsContentLabelPref.Visibility,
            labelerDid: Coder::Coder.Text<W3C.DID>?
        ) {
            self.type = type
            self.label = label
            self.visibility = visibility
            self.labelerDid = labelerDid
        }
    }
}

extension Bluesky.AppBskyActorDefsContentLabelPref.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyActorDefsContentLabelPref.Visibility {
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

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ignore: "ignore"
        case .show: "show"
        case .warn: "warn"
        case .hide: "hide"
        case .other(let value): value
        }
    }
}

extension Bluesky.AppBskyActorDefsContentLabelPref {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyActorDefsContentLabelPref = "app.bsky.actor.defs#contentLabelPref"
    }
}

extension Bluesky.AppBskyActorDefsContentLabelPref {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ignore
        case show
        case warn
        case hide
        case other(String)
    }
}
