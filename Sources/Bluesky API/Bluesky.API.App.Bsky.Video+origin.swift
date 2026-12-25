public import IETF_RFC_3986

extension Bluesky.API.App.Bsky.Video {
    public static let host = "video.bsky.app"
    public static let origin = IETF.RFC.`3986`.URI(unchecked: "https://" + host)

    public static let audience = "did:web:" + host

    public static let bound = "com.atproto.repo.uploadBlob"

    public static let limits = "app.bsky.video.getUploadLimits"

    public static let type = "video/mp4"
    public static let limit: Int64 = 300_000_000
}
