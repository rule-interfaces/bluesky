public import IETF_RFC_3986

extension Bluesky.App.Video {
    public static let origin = IETF.RFC.`3986`.URI(unchecked: "https://" + host)

    public static let audience = Bluesky.Atproto.DID(unchecked: "did:web:" + host)
}
