public import Bluesky
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros
public import W3C_DID
import W3C_DID_JSON

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyConvoDefsMessageRef: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ChatBskyConvoDefsMessageRef.TypeValue
        public var did: Coder::Coder.Text<W3C.DID>
        @Named("convoId")
        public var convoId: String
        @Named("messageId")
        public var messageId: String

        public init(did: Coder::Coder.Text<W3C.DID>, convoId: String, messageId: String) {
            self.did = did
            self.convoId = convoId
            self.messageId = messageId
            self.type = .chatBskyConvoDefsMessageRef
        }

        private init(type: Bluesky.ChatBskyConvoDefsMessageRef.TypeValue, did: Coder::Coder.Text<W3C.DID>, convoId: String, messageId: String) {
            self.type = type
            self.did = did
            self.convoId = convoId
            self.messageId = messageId
        }
    }
}

extension Bluesky.ChatBskyConvoDefsMessageRef.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ChatBskyConvoDefsMessageRef {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatBskyConvoDefsMessageRef = "chat.bsky.convo.defs#messageRef"
    }
}
