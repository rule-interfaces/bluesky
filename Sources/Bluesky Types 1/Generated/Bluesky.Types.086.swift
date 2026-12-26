public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoSpaceApplyWritesDeleteResult: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ComAtprotoSpaceApplyWritesDeleteResult.TypeValue

        public init() {
            self.type = .comAtprotoSpaceApplyWritesDeleteResult
        }

        private init(type: Bluesky.ComAtprotoSpaceApplyWritesDeleteResult.TypeValue) {
            self.type = type
        }
    }
}

extension Bluesky.ComAtprotoSpaceApplyWritesDeleteResult.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ComAtprotoSpaceApplyWritesDeleteResult {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case comAtprotoSpaceApplyWritesDeleteResult = "com.atproto.space.applyWrites#deleteResult"
    }
}
