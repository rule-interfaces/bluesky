import Bluesky_API
import Testing

extension Bluesky.Atproto.TID {
    @Suite
    struct Test {
        @Suite
        struct Unit {}
    }
}

extension Bluesky.Atproto.TID.Test.Unit {
    @Test
    func `a TID is 13 characters of base32-sortable: zero, a known moment, and the specification's examples`() {
        #expect(Bluesky.Atproto.TID(microseconds: 0, clock: 0).description == "2222222222222")
        #expect(Bluesky.Atproto.TID(microseconds: 1, clock: 0).description == "2222222222322")
        #expect(Bluesky.Atproto.TID(microseconds: (1 << 53) - 1, clock: 1023).description == "bzzzzzzzzzzzz")
        let moment = Bluesky.Atproto.TID(microseconds: 1_795_000_000_000_000, clock: 7)
        #expect(Bluesky.Atproto.TID(moment.description) == moment)
        #expect(moment.description < Bluesky.Atproto.TID(microseconds: 1_795_000_000_000_001, clock: 7).description)
        for valid in ["3jzfcijpj2z2a", "7777777777777", "3zzzzzzzzzzzz", "2222222222222"] {
            #expect(Bluesky.Atproto.TID(valid) != nil)
        }
        for invalid in ["3jzfcijpj2z21", "0000000000000", "3JZFCIJPJ2Z2A", "3jzfcijpj2z2aa", "3jzfcijpj2z2", "222", "3jzf-cij-pj2z-2a", "zzzzzzzzzzzzz", "kjzfcijpj2z2a"] {
            #expect(Bluesky.Atproto.TID(invalid) == nil)
        }
    }
}
