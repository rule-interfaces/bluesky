#if HTTPClient
    public import Bluesky
    public import HTTP
    public import HTTP_Client
    import IETF_RFC_6750
    public import IETF_RFC_9110

    extension Bluesky {
        public static func client(over client: HTTP.Client) -> HTTP.Client {
            client.origin(Bluesky.Atproto.Server.entry)
        }

        public static func client(
            session: Bluesky.Atproto.Server.Session,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            let bearer: IETF.RFC.`6750`.Bearer
            do throws(IETF.RFC.`6750`.Bearer.Error) {
                bearer = try IETF.RFC.`6750`.Bearer(token: session.access)
            } catch {
                throw .invalidFieldValue(value: "", reason: error.description)
            }
            return try client.origin(session.origin).bearer(bearer)
        }

        public static func client(
            video token: Bluesky.Atproto.Server.Token,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            let bearer: IETF.RFC.`6750`.Bearer
            do throws(IETF.RFC.`6750`.Bearer.Error) {
                bearer = try IETF.RFC.`6750`.Bearer(token: token.token)
            } catch {
                throw .invalidFieldValue(value: "", reason: error.description)
            }
            return try client.origin(Bluesky.App.Video.origin).bearer(bearer)
        }

        public static func client(video client: HTTP.Client) -> HTTP.Client {
            client.origin(Bluesky.App.Video.origin)
        }
    }
#endif
