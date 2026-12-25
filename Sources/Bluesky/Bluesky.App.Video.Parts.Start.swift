import Coder_Macros
public import JSON
public import JSON_Macros
import Product_Macro

extension Bluesky.App.Video.Parts {
    @Coded(nulls: .omitted)
    @Memberwise
    @frozen public struct Start: JSON.Coded, Hashable {
        @Named("sizeBytes")
        public var size: Cardinal
        @Named("mimeType")
        public var type: String = Bluesky.App.Embed.Video.type
        public var name: String
        public var width: Cardinal?
        public var height: Cardinal?
    }
}
