public import Form
public import JSON

extension Bluesky.Atproto {
    @frozen public struct URI: RawRepresentable, Hashable, Sendable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension Bluesky.Atproto.URI {
    public init(did: Bluesky.Atproto.DID, collection: String, key: Bluesky.Atproto.TID) {
        let repository = did.description
        let record = key.description
        var value = ""
        value.reserveCapacity("at:////".utf8.count + repository.utf8.count + collection.utf8.count + record.utf8.count)
        value += "at://"
        value += repository
        value += "/"
        value += collection
        value += "/"
        value += record
        self.init(rawValue: value)
    }
}

extension Bluesky.Atproto.URI: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.init(rawValue: value)
    }
}

extension Bluesky.Atproto.URI: LosslessStringConvertible {
    public init(_ description: String) {
        self.init(rawValue: description)
    }

    public var description: String { rawValue }
}

extension Bluesky.Atproto.URI: JSON.Coded, Form.Coded {}
