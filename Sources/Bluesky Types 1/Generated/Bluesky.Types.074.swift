public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoRepoApplyWritesDeleteResult: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ComAtprotoRepoApplyWritesDeleteResult.TypeValue

        public init() {
            self.type = .comAtprotoRepoApplyWritesDeleteResult
        }

        private init(type: Bluesky.ComAtprotoRepoApplyWritesDeleteResult.TypeValue) {
            self.type = type
        }
    }
}

extension Bluesky.ComAtprotoRepoApplyWritesDeleteResult.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ComAtprotoRepoApplyWritesDeleteResult {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case comAtprotoRepoApplyWritesDeleteResult = "com.atproto.repo.applyWrites#deleteResult"
    }
}
