public import JSON

extension Bluesky.AppBskyFeedPost {
    public static let collection = "app.bsky.feed.post"

    public static let graphemes = 300
    public static let bytes = 3000
    public static let languages = 3

    public var isWithinLimits: Bool {
        text.count <= Self.graphemes && text.utf8.count <= Self.bytes && (langs?.count ?? 0) <= Self.languages
    }

    public func record() throws(JSON.Error) -> JSON {
        let written = try Self.coder.json(self)
        return .object([("$type", .string(Self.collection))] + (written.object ?? []))
    }

    public static func address(of key: Bluesky.Atproto.TID, by did: String) -> String {
        let profile = "https://bsky.app/profile/"
        let post = "/post/"
        var address = ""
        address.reserveCapacity(profile.utf8.count + did.utf8.count + post.utf8.count + key.description.utf8.count)
        address += profile
        address += did
        address += post
        address += key.description
        return address
    }
}
