#if HTTPClient
    public import Bluesky_API
    public import HTTP
    public import HTTP_Client
    import IETF_RFC_6750
    public import IETF_RFC_9110

    extension Bluesky {
        public static func client(over client: HTTP.Client) -> HTTP.Client {
            client.origin(Bluesky.API.entry)
        }

        public static func client(
            session: Bluesky.API.Com.Atproto.Server.Reply.CreateSession,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            let bearer: IETF.RFC.`6750`.Bearer
            do throws(IETF.RFC.`6750`.Bearer.Error) {
                bearer = try IETF.RFC.`6750`.Bearer(token: session.accessJwt)
            } catch {
                throw .invalidFieldValue(value: "", reason: error.description)
            }
            return try client.origin(session.origin).bearer(bearer)
        }

        public static func client(
            video token: Bluesky.API.Com.Atproto.Server.Reply.GetServiceAuth,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            let bearer: IETF.RFC.`6750`.Bearer
            do throws(IETF.RFC.`6750`.Bearer.Error) {
                bearer = try IETF.RFC.`6750`.Bearer(token: token.token)
            } catch {
                throw .invalidFieldValue(value: "", reason: error.description)
            }
            return try client.origin(Bluesky.API.App.Bsky.Video.origin).bearer(bearer)
        }

        public static func client(video client: HTTP.Client) -> HTTP.Client {
            client.origin(Bluesky.API.App.Bsky.Video.origin)
        }
    }
#endif
