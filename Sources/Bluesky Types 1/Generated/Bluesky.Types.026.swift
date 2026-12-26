public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros
public import W3C_DID
import W3C_DID_JSON

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyGraphDefsRelationship: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyGraphDefsRelationship.TypeValue
        public var did: Coder::Coder.Text<W3C.DID>
        public var following: Coder::Coder.Text<Bluesky.ATProtocol.URI>?
        @Named("followedBy")
        public var followedBy: Coder::Coder.Text<Bluesky.ATProtocol.URI>?
        public var blocking: Coder::Coder.Text<Bluesky.ATProtocol.URI>?
        @Named("blockedBy")
        public var blockedBy: Coder::Coder.Text<Bluesky.ATProtocol.URI>?
        @Named("blockingByList")
        public var blockingByList: Coder::Coder.Text<Bluesky.ATProtocol.URI>?
        @Named("blockedByList")
        public var blockedByList: Coder::Coder.Text<Bluesky.ATProtocol.URI>?

        public init(
            did: Coder::Coder.Text<W3C.DID>,
            following: Coder::Coder.Text<Bluesky.ATProtocol.URI>? = nil,
            followedBy: Coder::Coder.Text<Bluesky.ATProtocol.URI>? = nil,
            blocking: Coder::Coder.Text<Bluesky.ATProtocol.URI>? = nil,
            blockedBy: Coder::Coder.Text<Bluesky.ATProtocol.URI>? = nil,
            blockingByList: Coder::Coder.Text<Bluesky.ATProtocol.URI>? = nil,
            blockedByList: Coder::Coder.Text<Bluesky.ATProtocol.URI>? = nil
        ) {
            self.did = did
            self.following = following
            self.followedBy = followedBy
            self.blocking = blocking
            self.blockedBy = blockedBy
            self.blockingByList = blockingByList
            self.blockedByList = blockedByList
            self.type = .appBskyGraphDefsRelationship
        }

        private init(
            type: Bluesky.AppBskyGraphDefsRelationship.TypeValue,
            did: Coder::Coder.Text<W3C.DID>,
            following: Coder::Coder.Text<Bluesky.ATProtocol.URI>?,
            followedBy: Coder::Coder.Text<Bluesky.ATProtocol.URI>?,
            blocking: Coder::Coder.Text<Bluesky.ATProtocol.URI>?,
            blockedBy: Coder::Coder.Text<Bluesky.ATProtocol.URI>?,
            blockingByList: Coder::Coder.Text<Bluesky.ATProtocol.URI>?,
            blockedByList: Coder::Coder.Text<Bluesky.ATProtocol.URI>?
        ) {
            self.type = type
            self.did = did
            self.following = following
            self.followedBy = followedBy
            self.blocking = blocking
            self.blockedBy = blockedBy
            self.blockingByList = blockingByList
            self.blockedByList = blockedByList
        }
    }
}

extension Bluesky.AppBskyGraphDefsRelationship.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyGraphDefsRelationship {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyGraphDefsRelationship = "app.bsky.graph.defs#relationship"
    }
}
