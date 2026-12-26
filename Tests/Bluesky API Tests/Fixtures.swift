import Bluesky_API
import Byte
import Coder
import IETF_RFC_3339

func text(_ bytes: [Byte]?) -> String {
    String(decoding: (bytes ?? []).map(\.bitPattern), as: UTF8.self)
}

func bytes(_ text: String) -> [Byte] {
    text.utf8.map { Byte(bitPattern: $0) }
}

let moment = Coder::Coder.Text("2026-12-09T17:56:40Z") { text throws(IETF.RFC.`3339`.DateTime.Error) in try IETF.RFC.`3339`.DateTime(text) }

let blob = Bluesky.Blob(
    ref: .init(link: Coder::Coder.Text("bafkreiinvented", read: Bluesky.ATProtocol.CID.init)),
    mimeType: "video/mp4",
    size: 4
)

let key = Bluesky.ATProtocol.TID(microseconds: 1_796_838_700_000_000, clock: 5)

let invented = Coder::Coder.Text("did:plc:invented", read: W3C.DID.init)

let account = Coder::Coder.Text("did:plc:invented", read: Bluesky.ATProtocol.Identifier.init)

let recordKey = Coder::Coder.Text(key.description, read: Bluesky.ATProtocol.Record.Key.init)
