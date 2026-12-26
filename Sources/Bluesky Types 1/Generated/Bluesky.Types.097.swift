public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoSpaceNotifySpaceUpdateSpaceDeleted: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ComAtprotoSpaceNotifySpaceUpdateSpaceDeleted.TypeValue

        public init() {
            self.type = .comAtprotoSpaceNotifySpaceUpdateSpaceDeleted
        }

        private init(type: Bluesky.ComAtprotoSpaceNotifySpaceUpdateSpaceDeleted.TypeValue) {
            self.type = type
        }
    }
}

extension Bluesky.ComAtprotoSpaceNotifySpaceUpdateSpaceDeleted.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ComAtprotoSpaceNotifySpaceUpdateSpaceDeleted {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case comAtprotoSpaceNotifySpaceUpdateSpaceDeleted = "com.atproto.space.notifySpaceUpdate#spaceDeleted"
    }
}
