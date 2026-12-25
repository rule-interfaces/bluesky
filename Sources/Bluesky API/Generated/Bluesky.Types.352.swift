import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsBlobView: Hashable, Sendable, JSON.Coded {
        public var cid: String
        @Named("mimeType")
        public var mimeType: String
        public var size: Int64
        @Named("createdAt")
        public var createdAt: String
        public var details: Bluesky.ToolsOzoneModerationDefsBlobView.Details?
        public var moderation: Bluesky.ToolsOzoneModerationDefsModeration?

        public init(
            cid: String,
            mimeType: String,
            size: Int64,
            createdAt: String,
            details: Bluesky.ToolsOzoneModerationDefsBlobView.Details? = nil,
            moderation: Bluesky.ToolsOzoneModerationDefsModeration? = nil
        ) {
            self.cid = cid
            self.mimeType = mimeType
            self.size = size
            self.createdAt = createdAt
            self.details = details
            self.moderation = moderation
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsBlobView {
    public enum Details: Hashable, Sendable, JSON.Coded {
        indirect case toolsOzoneModerationDefsImageDetails(Bluesky.ToolsOzoneModerationDefsImageDetails)
        indirect case toolsOzoneModerationDefsVideoDetails(Bluesky.ToolsOzoneModerationDefsVideoDetails)
        case other(JSON)
        public static var coder: Bluesky.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#videoDetails") {
                        return .toolsOzoneModerationDefsVideoDetails(try Bluesky.ToolsOzoneModerationDefsVideoDetails.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#imageDetails") {
                        return .toolsOzoneModerationDefsImageDetails(try Bluesky.ToolsOzoneModerationDefsImageDetails.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .toolsOzoneModerationDefsImageDetails(let value): try Bluesky.ToolsOzoneModerationDefsImageDetails.coder.json(value)
                    case .toolsOzoneModerationDefsVideoDetails(let value): try Bluesky.ToolsOzoneModerationDefsVideoDetails.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
