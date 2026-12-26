public import Coder
public import IETF_RFC_3986

extension Bluesky.API.App.Bsky.Video {
    public static let host = "video.bsky.app"
    public static let origin = IETF.RFC.`3986`.URI(unchecked: "https://" + host)

    public static let audience = "did:web:" + host

    public static let bound = Coder::Coder.Text("com.atproto.repo.uploadBlob", read: Bluesky.ATProtocol.NSID.init)

    public static let limits = Coder::Coder.Text("app.bsky.video.getUploadLimits", read: Bluesky.ATProtocol.NSID.init)

    public static let type = "video/mp4"
    public static let limit: Int64 = 300_000_000
}
