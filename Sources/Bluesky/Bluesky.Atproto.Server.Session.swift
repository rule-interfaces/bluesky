import Coder_Macros
public import IETF_RFC_3986
public import JSON
public import JSON_Macros

extension Bluesky.Atproto.Server {
    @Coded(nulls: .omitted)
    @frozen public struct Session: JSON.Coded, Hashable, Sendable {
        public var did: Bluesky.Atproto.DID
        public var handle: String
        @Named("accessJwt")
        public var access: String
        @Named("refreshJwt")
        public var refresh: String
        @Named("emailConfirmed")
        public var confirmed: Bool?
        @Named("didDoc")
        public var document: Document?
    }
}

extension Bluesky.Atproto.Server.Session {
    public init(
        did: Bluesky.Atproto.DID,
        handle: String,
        access: String,
        refresh: String,
        confirmed: Bool? = nil,
        server: String? = nil
    ) {
        self.did = did
        self.handle = handle
        self.access = access
        self.refresh = refresh
        self.confirmed = confirmed
        self.document = server.map(Document.init(server:))
    }

    public var server: String? { document?.server }
}

extension Bluesky.Atproto.Server.Session {
    public var origin: IETF.RFC.`3986`.URI {
        guard var server, !server.isEmpty else { return Bluesky.Atproto.Server.entry }
        while server.hasSuffix("/") { server.removeLast() }
        return IETF.RFC.`3986`.URI(unchecked: server)
    }

    public var audience: Bluesky.Atproto.DID? {
        var host = origin.value
        for scheme in ["https://", "http://"] where host.hasPrefix(scheme) {
            host.removeFirst(scheme.count)
        }
        return Bluesky.Atproto.DID("did:web:" + host)
    }
}
