public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Bluesky_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros
public import W3C_DID
import W3C_DID_JSON

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyFeedDefsGeneratorViewMember: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyFeedDefsGeneratorViewMember.TypeValue
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        public var cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>
        public var did: Coder::Coder.Text<W3C.DID>
        public var creator: Bluesky.AppBskyActorDefsProfileView
        @Named("displayName")
        public var displayName: String
        @Named("indexedAt")
        public var indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?
        @Named("descriptionFacets")
        public var descriptionFacets: [Bluesky.AppBskyRichtextFacet]?
        public var avatar: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("likeCount")
        public var likeCount: Int64?
        @Named("acceptsInteractions")
        public var acceptsInteractions: Bool?
        public var labels: [Bluesky.ComAtprotoLabelDefsLabel]?
        public var viewer: Bluesky.AppBskyFeedDefsGeneratorViewerState?
        @Named("contentMode")
        public var contentMode: Bluesky.AppBskyFeedDefsGeneratorViewMember.ContentMode?

        public init(
            uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
            cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>,
            did: Coder::Coder.Text<W3C.DID>,
            creator: Bluesky.AppBskyActorDefsProfileView,
            displayName: String,
            indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil,
            descriptionFacets: [Bluesky.AppBskyRichtextFacet]? = nil,
            avatar: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            likeCount: Int64? = nil,
            acceptsInteractions: Bool? = nil,
            labels: [Bluesky.ComAtprotoLabelDefsLabel]? = nil,
            viewer: Bluesky.AppBskyFeedDefsGeneratorViewerState? = nil,
            contentMode: Bluesky.AppBskyFeedDefsGeneratorViewMember.ContentMode? = nil
        ) {
            self.uri = uri
            self.cid = cid
            self.did = did
            self.creator = creator
            self.displayName = displayName
            self.indexedAt = indexedAt
            self.description = description
            self.descriptionFacets = descriptionFacets
            self.avatar = avatar
            self.likeCount = likeCount
            self.acceptsInteractions = acceptsInteractions
            self.labels = labels
            self.viewer = viewer
            self.contentMode = contentMode
            self.type = .appBskyFeedDefsGeneratorView
        }

        private init(
            type: Bluesky.AppBskyFeedDefsGeneratorViewMember.TypeValue,
            uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
            cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>,
            did: Coder::Coder.Text<W3C.DID>,
            creator: Bluesky.AppBskyActorDefsProfileView,
            displayName: String,
            indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String?,
            descriptionFacets: [Bluesky.AppBskyRichtextFacet]?,
            avatar: Coder::Coder.Text<IETF.RFC.`3986`.URI>?,
            likeCount: Int64?,
            acceptsInteractions: Bool?,
            labels: [Bluesky.ComAtprotoLabelDefsLabel]?,
            viewer: Bluesky.AppBskyFeedDefsGeneratorViewerState?,
            contentMode: Bluesky.AppBskyFeedDefsGeneratorViewMember.ContentMode?
        ) {
            self.type = type
            self.uri = uri
            self.cid = cid
            self.did = did
            self.creator = creator
            self.displayName = displayName
            self.indexedAt = indexedAt
            self.description = description
            self.descriptionFacets = descriptionFacets
            self.avatar = avatar
            self.likeCount = likeCount
            self.acceptsInteractions = acceptsInteractions
            self.labels = labels
            self.viewer = viewer
            self.contentMode = contentMode
        }
    }
}

extension Bluesky.AppBskyFeedDefsGeneratorViewMember.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyFeedDefsGeneratorViewMember.ContentMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "app.bsky.feed.defs#contentModeUnspecified": .appBskyFeedDefsContentModeUnspecified
            case "app.bsky.feed.defs#contentModeVideo": .appBskyFeedDefsContentModeVideo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .appBskyFeedDefsContentModeUnspecified: "app.bsky.feed.defs#contentModeUnspecified"
        case .appBskyFeedDefsContentModeVideo: "app.bsky.feed.defs#contentModeVideo"
        case .other(let value): value
        }
    }
}

extension Bluesky.AppBskyFeedDefsGeneratorViewMember {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyFeedDefsGeneratorView = "app.bsky.feed.defs#generatorView"
    }
}

extension Bluesky.AppBskyFeedDefsGeneratorViewMember {
    public enum ContentMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case appBskyFeedDefsContentModeUnspecified
        case appBskyFeedDefsContentModeVideo
        case other(String)
    }
}
