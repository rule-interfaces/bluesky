public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyActorDefsSavedFeedsPref: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyActorDefsSavedFeedsPref.TypeValue
        public var pinned: [Coder::Coder.Text<Bluesky.ATProtocol.URI>]
        public var saved: [Coder::Coder.Text<Bluesky.ATProtocol.URI>]
        @Named("timelineIndex")
        public var timelineIndex: Int64?

        public init(pinned: [Coder::Coder.Text<Bluesky.ATProtocol.URI>], saved: [Coder::Coder.Text<Bluesky.ATProtocol.URI>], timelineIndex: Int64? = nil) {
            self.pinned = pinned
            self.saved = saved
            self.timelineIndex = timelineIndex
            self.type = .appBskyActorDefsSavedFeedsPref
        }

        private init(
            type: Bluesky.AppBskyActorDefsSavedFeedsPref.TypeValue,
            pinned: [Coder::Coder.Text<Bluesky.ATProtocol.URI>],
            saved: [Coder::Coder.Text<Bluesky.ATProtocol.URI>],
            timelineIndex: Int64?
        ) {
            self.type = type
            self.pinned = pinned
            self.saved = saved
            self.timelineIndex = timelineIndex
        }
    }
}

extension Bluesky.AppBskyActorDefsSavedFeedsPref.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyActorDefsSavedFeedsPref {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyActorDefsSavedFeedsPref = "app.bsky.actor.defs#savedFeedsPref"
    }
}
