public import IETF_RFC_3986
extension Bluesky.Atproto {
    public enum Server {}
}

extension Bluesky.Atproto.Server {
    public static let entry = IETF.RFC.`3986`.URI(unchecked: "https://bsky.social")
}
