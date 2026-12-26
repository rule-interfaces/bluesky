import Bluesky_API
import JSON
import Testing

extension Bluesky.API.Com.Atproto.Server.Reply.CreateSession {
    @Suite
    struct Test {
        @Suite
        struct Unit {}
    }
}

extension Bluesky.API.Com.Atproto.Server.Reply.CreateSession.Test.Unit {
    @Test
    func `a session reads the account's own server from its DID document, whatever else the document holds`() throws {
        let reply = #"""
            {"accessJwt":"access","refreshJwt":"refresh","handle":"lantern.example","did":"did:plc:invented","emailConfirmed":true,
             "didDoc":{"@context":["https://www.w3.org/ns/did/v1"],"id":"did:plc:invented","alsoKnownAs":["at://lantern.example"],
             "service":[{"id":"#other","type":"X","serviceEndpoint":{"uri":"https://other.example"}},1,
             {"id":"#atproto_pds","type":"AtprotoPersonalDataServer","serviceEndpoint":"https://pds.example/"}]},"active":true}
            """#
        let session = try Bluesky.API.Com.Atproto.Server.Reply.CreateSession.coder.parse(reply)

        #expect(session.server == "https://pds.example/")
        #expect(session.origin.value == "https://pds.example")
        #expect(session.audience == "did:web:pds.example")
        #expect(session.emailConfirmed == true)
    }

    @Test
    func `a session without a document goes to the entry`() throws {
        let bare = try Bluesky.API.Com.Atproto.Server.Reply.CreateSession.coder.parse(#"{"accessJwt":"a","refreshJwt":"r","handle":"h.example","did":"did:plc:invented"}"#)

        #expect(bare.server == nil && bare.emailConfirmed == nil)
        #expect(bare.origin == Bluesky.API.entry)
        #expect(bare.audience == "did:web:bsky.social")
        #expect(throws: JSON.Error.self) {
            try Bluesky.API.Com.Atproto.Server.Reply.CreateSession.coder.parse(#"{"refreshJwt":"r","handle":"h","did":"did:plc:x"}"#)
        }
    }
}
