public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyDraftDefsDraftWithId: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<Bluesky.ATProtocol.TID>
        public var draft: Bluesky.AppBskyDraftDefsDraft

        public init(id: Coder::Coder.Text<Bluesky.ATProtocol.TID>, draft: Bluesky.AppBskyDraftDefsDraft) {
            self.id = id
            self.draft = draft
        }
    }
}
