import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky.Atproto.Repo {
    @Coded
    @frozen public struct Record: JSON.Coded, Hashable, Sendable {
        public var uri: Bluesky.Atproto.URI
        public var cid: Bluesky.Atproto.CID

        public init(uri: Bluesky.Atproto.URI, cid: Bluesky.Atproto.CID) {
            self.uri = uri
            self.cid = cid
        }
    }
}

extension Bluesky.Atproto.Repo.Record {
    public init(did: Bluesky.Atproto.DID, collection: String, key: Bluesky.Atproto.TID, cid: Bluesky.Atproto.CID) {
        self.init(uri: Bluesky.Atproto.URI(did: did, collection: collection, key: key), cid: cid)
    }
}
