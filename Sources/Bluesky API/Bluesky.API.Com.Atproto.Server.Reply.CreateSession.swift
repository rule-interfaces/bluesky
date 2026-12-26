public import IETF_RFC_3986

extension Bluesky.API.Com.Atproto.Server.Reply.CreateSession {
    public var server: String? {
        for service in didDoc?["service"].array ?? [] where service["id"].value.string?.hasSuffix("#atproto_pds") == true {
            return service["serviceEndpoint"].value.string
        }
        return nil
    }

    public var origin: IETF.RFC.`3986`.URI {
        guard let server, !server.isEmpty else { return Bluesky.API.entry }
        return IETF.RFC.`3986`.URI(unchecked: String(Self.trimmed(server)))
    }

    public var audience: String? {
        var host =
            if let server, !server.isEmpty { Self.trimmed(server) } else { Substring(Bluesky.API.entry.value) }
        for scheme in ["https://", "http://"] where host.hasPrefix(scheme) {
            host = host.dropFirst(scheme.count)
        }
        return host.isEmpty || host.contains("/") ? nil : "did:web:" + host
    }

    private static func trimmed(_ server: String) -> Substring {
        var trimmed = Substring(server)
        while trimmed.hasSuffix("/") { trimmed = trimmed.dropLast() }
        return trimmed
    }
}
