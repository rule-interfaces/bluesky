import Coder_Macros
public import JSON
public import JSON_Macros
import Product_Macro

extension Bluesky.App.Video {
    @Coded(nulls: .omitted)
    @Memberwise
    @frozen public struct Limits: JSON.Coded, Hashable {
        @Named("canUpload")
        public var allowed: Bool
        @Named("remainingDailyVideos")
        public var videos: Cardinal? = nil
        @Named("remainingDailyBytes")
        public var bytes: Cardinal? = nil
        public var message: String?
        public var error: String?
    }
}

extension Bluesky.App.Video.Limits {
    public static let method = "app.bsky.video.getUploadLimits"
}
