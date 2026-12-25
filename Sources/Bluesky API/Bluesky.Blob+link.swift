extension Bluesky.Blob {
    public init(link: String, mimeType: String, size: Int64) {
        self.init(type: "blob", ref: Ref(link: link), mimeType: mimeType, size: size)
    }

    public var link: String { ref.link }
}
