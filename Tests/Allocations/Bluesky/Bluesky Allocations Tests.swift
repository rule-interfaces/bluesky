#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Bluesky
    import HTTP_Router
    import JSON
    import Testing

    extension Allocations {
        @Test
        func `Bluesky.App.Video.API.Abort.route is within its count`() {
            Self.record("Bluesky.App.Video.API.Abort.route", expected: 3) {
                Benchmark.consume(Bluesky.App.Video.API.Abort.route)
            }
        }

        @Test
        func `Bluesky.App.Video.API.Finish.route is within its count`() {
            Self.record("Bluesky.App.Video.API.Finish.route", expected: 3) {
                Benchmark.consume(Bluesky.App.Video.API.Finish.route)
            }
        }

        @Test
        func `Bluesky.App.Video.API.Job.route is within its count`() {
            Self.record("Bluesky.App.Video.API.Job.route", expected: 3) {
                Benchmark.consume(Bluesky.App.Video.API.Job.route)
            }
        }

        @Test
        func `Bluesky.App.Video.API.Limits.route is within its count`() {
            Self.record("Bluesky.App.Video.API.Limits.route", expected: 3) {
                Benchmark.consume(Bluesky.App.Video.API.Limits.route)
            }
        }

        @Test
        func `Bluesky.App.Video.API.Send.route is within its count`() {
            Self.record("Bluesky.App.Video.API.Send.route", expected: 3) {
                Benchmark.consume(Bluesky.App.Video.API.Send.route)
            }
        }

        @Test
        func `Bluesky.App.Video.API.Start.route is within its count`() {
            Self.record("Bluesky.App.Video.API.Start.route", expected: 3) {
                Benchmark.consume(Bluesky.App.Video.API.Start.route)
            }
        }

        @Test
        func `Bluesky.App.Video.API.Upload.route is within its count`() {
            Self.record("Bluesky.App.Video.API.Upload.route", expected: 3) {
                Benchmark.consume(Bluesky.App.Video.API.Upload.route)
            }
        }

        @Test
        func `Bluesky.Atproto.Repo.API.Create.route is within its count`() {
            Self.record("Bluesky.Atproto.Repo.API.Create.route", expected: 3) {
                Benchmark.consume(Bluesky.Atproto.Repo.API.Create.route)
            }
        }

        @Test
        func `Bluesky.Atproto.Repo.API.Find.route is within its count`() {
            Self.record("Bluesky.Atproto.Repo.API.Find.route", expected: 3) {
                Benchmark.consume(Bluesky.Atproto.Repo.API.Find.route)
            }
        }

        @Test
        func `Bluesky.Atproto.Server.API.Session.route is within its count`() {
            Self.record("Bluesky.Atproto.Server.API.Session.route", expected: 3) {
                Benchmark.consume(Bluesky.Atproto.Server.API.Session.route)
            }
        }

        @Test
        func `Bluesky.Atproto.Server.API.Token.route is within its count`() {
            Self.record("Bluesky.Atproto.Server.API.Token.route", expected: 3) {
                Benchmark.consume(Bluesky.Atproto.Server.API.Token.route)
            }
        }

        @Test
        func `the calls that build a text are within their counts`() {
            let did = Bluesky.Atproto.DID(unchecked: "did:web:pds.example")
            let key = Bluesky.Atproto.TID(microseconds: 1_795_000_000_000_000, clock: 7)
            let cid = Bluesky.Atproto.CID(rawValue: "bafyreib2rxk3rybk3aobmv5cjuql3bm2twh4jo5uxgf5kpqcsgz7soitae")
            Self.record("Bluesky.Atproto.URI.init(did:collection:key:)", expected: 1) {
                Benchmark.consume(Bluesky.Atproto.URI(did: did, collection: "app.bsky.feed.post", key: key))
            }
            Self.record("Bluesky.Atproto.Repo.Record.init(did:collection:key:cid:)", expected: 1) {
                Benchmark.consume(Bluesky.Atproto.Repo.Record(did: did, collection: "app.bsky.feed.post", key: key, cid: cid))
            }
            let session = Bluesky.Atproto.Server.Session(did: did, handle: "invented.example", access: "access", refresh: "refresh")
            let hosted = Bluesky.Atproto.Server.Session(did: did, handle: "invented.example", access: "access", refresh: "refresh", server: "https://pds.example")
            Self.record("Bluesky.Atproto.Server.Session.origin", expected: 1) {
                Benchmark.consume(hosted.origin)
            }
            Self.record("Bluesky.Atproto.Server.Session.audience", expected: 1) {
                Benchmark.consume(hosted.audience)
            }
        }

        @Test
        func `serializing into an empty buffer is within its count`() {
            let feature = Bluesky.App.Richtext.Facet.Feature.tag("law")
            let document = Bluesky.Atproto.Server.Session.Document(server: nil)
            Self.record("Bluesky.App.Richtext.Facet.Feature.Coder.serialize(_:into:)", expected: 1) {
                var buffer: [UInt8] = []
                do throws(JSON.Error) {
                    try Bluesky.App.Richtext.Facet.Feature.coder.serialize(feature, into: &buffer)
                } catch {
                    Benchmark.consume(error)
                }
                Benchmark.consume(buffer)
            }
            Self.record("Bluesky.Atproto.Server.Session.Document.Coder.serialize(_:into:)", expected: 1) {
                var buffer: [UInt8] = []
                do throws(JSON.Error) {
                    try Bluesky.Atproto.Server.Session.Document.coder.serialize(document, into: &buffer)
                } catch {
                    Benchmark.consume(error)
                }
                Benchmark.consume(buffer)
            }
        }
    }
#endif
