import Coder

extension Bluesky.Blob {
    public init(link: String, mimeType: String, size: Int64) {
        self.init(ref: Ref(link: Coder::Coder.Text(link, read: Bluesky.ATProtocol.CID.init)), mimeType: mimeType, size: size)
    }

    public var link: String { ref.link.text }
}
