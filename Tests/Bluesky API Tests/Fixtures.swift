import Bluesky_API
import Byte

func text(_ bytes: [Byte]?) -> String {
    String(decoding: (bytes ?? []).map(\.bitPattern), as: UTF8.self)
}

func bytes(_ text: String) -> [Byte] {
    text.utf8.map { Byte(bitPattern: $0) }
}

let moment = "2026-12-09T17:56:40Z"

let blob = Bluesky.Blob(link: "bafkreiinvented", mimeType: "video/mp4", size: 4)

let key = Bluesky.Atproto.TID(microseconds: 1_796_838_700_000_000, clock: 5)
