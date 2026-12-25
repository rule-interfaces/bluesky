import Coder_Macros
public import JSON
public import JSON_Macros
import Product_Macro

extension Bluesky.App.Video {
    @Coded(nulls: .omitted)
    @Memberwise
    @frozen public struct Job: JSON.Coded, Hashable {
        @Named("jobId")
        public var id: String
        public var state: State
        public var blob: Bluesky.Atproto.Repo.Blob?
        public var error: String?
        @Named("failureCode")
        public var code: String? = nil
        public var message: String?
    }
}
