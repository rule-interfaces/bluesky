#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Bluesky_API
    import Bluesky_API_HTTP_Client
    import HTTP
    import HTTP_Client
    import HTTP_Router
    import IETF_RFC_9110
    import Testing

    extension Allocations {
        @Test
        func `the clients are within their counts`() {
            let network = HTTP.Client.answered { _ in HTTP.Router.Response(status: .ok) }
            let session = Bluesky.API.Com.Atproto.Server.Reply.CreateSession(
                accessJwt: "access",
                refreshJwt: "refresh",
                handle: "invented.example",
                did: "did:web:pds.example"
            )
            let token = Bluesky.API.Com.Atproto.Server.Reply.GetServiceAuth(token: "invented")
            Self.record("Bluesky.client(over:)", expected: 3) {
                Benchmark.consume(Bluesky.client(over: network))
            }
            Self.record("Bluesky.client(session:over:)", expected: 6) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Bluesky.client(session: session, over: network))
                } catch {
                    Benchmark.consume(error)
                }
            }
            Self.record("Bluesky.client(video:)", expected: 3) {
                Benchmark.consume(Bluesky.client(video: network))
            }
            Self.record("Bluesky.client(video:over:)", expected: 6) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Bluesky.client(video: token, over: network))
                } catch {
                    Benchmark.consume(error)
                }
            }
        }
    }
#endif
