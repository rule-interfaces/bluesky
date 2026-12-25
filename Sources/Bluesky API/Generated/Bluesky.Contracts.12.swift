public import Byte
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Bluesky.API.App.Bsky {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Video: Video.Interface, Sendable {
        public protocol Interface {
            func abortUpload(_ request: Bluesky.API.App.Bsky.Video.Request.AbortUpload) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Video.Reply.AbortUpload
            func finishUpload(_ request: Bluesky.API.App.Bsky.Video.Request.FinishUpload) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Video.Reply.FinishUpload
            func getJobStatus(_ query: Bluesky.API.App.Bsky.Video.Request.GetJobStatusQuery) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Video.Reply.GetJobStatus
            func getUploadLimits() async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Video.Reply.GetUploadLimits
            func getUploadStatus(_ query: Bluesky.API.App.Bsky.Video.Request.GetUploadStatusQuery) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Video.Reply.GetUploadStatus
            func startUpload(_ request: Bluesky.API.App.Bsky.Video.Request.StartUpload) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Video.Reply.StartUpload
            func uploadPart(_ query: Bluesky.API.App.Bsky.Video.Request.UploadPartQuery, _ request: [Byte]) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Video.Reply.UploadPart
            func uploadVideo(_ query: Bluesky.API.App.Bsky.Video.Request.UploadVideoQuery, _ request: [Byte]) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Video.Reply.UploadVideo
        }
    }
}

extension Bluesky.API.App.Bsky.Video: HTTP.Interface {}

extension Bluesky.API.App.Bsky.Video.AbortUpload: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/app.bsky.video.abortUpload"
        HTTP.Body.json(Bluesky.API.App.Bsky.Video.Request.AbortUpload.self)
    }
}

extension Bluesky.API.App.Bsky.Video.FinishUpload: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/app.bsky.video.finishUpload"
        HTTP.Body.json(Bluesky.API.App.Bsky.Video.Request.FinishUpload.self)
    }
}

extension Bluesky.API.App.Bsky.Video.GetJobStatus: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.video.getJobStatus"
        HTTP.Query.form(Bluesky.API.App.Bsky.Video.Request.GetJobStatusQuery.self)
    }
}

extension Bluesky.API.App.Bsky.Video.GetUploadLimits: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.video.getUploadLimits"
    }
}

extension Bluesky.API.App.Bsky.Video.GetUploadStatus: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.video.getUploadStatus"
        HTTP.Query.form(Bluesky.API.App.Bsky.Video.Request.GetUploadStatusQuery.self)
    }
}

extension Bluesky.API.App.Bsky.Video.StartUpload: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/app.bsky.video.startUpload"
        HTTP.Body.json(Bluesky.API.App.Bsky.Video.Request.StartUpload.self)
    }
}

extension Bluesky.API.App.Bsky.Video.UploadPart: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/app.bsky.video.uploadPart"
        HTTP.Query.form(Bluesky.API.App.Bsky.Video.Request.UploadPartQuery.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
    }
}

extension Bluesky.API.App.Bsky.Video.UploadVideo: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/app.bsky.video.uploadVideo"
        HTTP.Query.form(Bluesky.API.App.Bsky.Video.Request.UploadVideoQuery.self)
        HTTP.Body.Coded(HTTP.Body.Octets(type: "video", subtype: "mp4"))
    }
}

extension Bluesky.API.App.Bsky.Video {
    public enum Request {}
}

extension Bluesky.API.App.Bsky.Video.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AbortUpload: Hashable, Sendable, JSON.Coded {
        @Named("jobId")
        public var jobId: String

        public init(jobId: String) {
            self.jobId = jobId
        }
    }
}

extension Bluesky.API.App.Bsky.Video.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FinishUpload: Hashable, Sendable, JSON.Coded {
        @Named("jobId")
        public var jobId: String

        public init(jobId: String) {
            self.jobId = jobId
        }
    }
}

extension Bluesky.API.App.Bsky.Video.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetJobStatusQuery: Hashable, Sendable, Form.Coded {
        @Named("jobId")
        public var jobId: String

        public init(jobId: String) {
            self.jobId = jobId
        }
    }
}

extension Bluesky.API.App.Bsky.Video.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetUploadStatusQuery: Hashable, Sendable, Form.Coded {
        @Named("jobId")
        public var jobId: String

        public init(jobId: String) {
            self.jobId = jobId
        }
    }
}

extension Bluesky.API.App.Bsky.Video.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StartUpload: Hashable, Sendable, JSON.Coded {
        @Named("sizeBytes")
        public var sizeBytes: Int64
        @Named("mimeType")
        public var mimeType: String
        public var name: String?
        @Named("durationMs")
        public var durationMs: Int64?
        public var width: Int64?
        public var height: Int64?

        public init(sizeBytes: Int64, mimeType: String, name: String? = nil, durationMs: Int64? = nil, width: Int64? = nil, height: Int64? = nil) {
            self.sizeBytes = sizeBytes
            self.mimeType = mimeType
            self.name = name
            self.durationMs = durationMs
            self.width = width
            self.height = height
        }
    }
}

extension Bluesky.API.App.Bsky.Video.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UploadPartQuery: Hashable, Sendable, Form.Coded {
        @Named("jobId")
        public var jobId: String
        @Named("partNumber")
        public var partNumber: Int64

        public init(jobId: String, partNumber: Int64) {
            self.jobId = jobId
            self.partNumber = partNumber
        }
    }
}

extension Bluesky.API.App.Bsky.Video.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UploadVideoQuery: Hashable, Sendable, Form.Coded {
        public var did: String
        public var name: String

        public init(did: String, name: String) {
            self.did = did
            self.name = name
        }
    }
}

extension Bluesky.API.App.Bsky.Video {
    public enum Reply {}
}

extension Bluesky.API.App.Bsky.Video.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AbortUpload: Hashable, Sendable, JSON.Coded {
        public var state: Bluesky.API.App.Bsky.Video.Reply.AbortUpload.State
        @Named("completedJobId")
        public var completedJobId: String?
        @Named("failureReason")
        public var failureReason: String?

        public init(state: Bluesky.API.App.Bsky.Video.Reply.AbortUpload.State, completedJobId: String? = nil, failureReason: String? = nil) {
            self.state = state
            self.completedJobId = completedJobId
            self.failureReason = failureReason
        }
    }
}

extension Bluesky.API.App.Bsky.Video.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FinishUpload: Hashable, Sendable, JSON.Coded {
        @Named("completedJobId")
        public var completedJobId: String
        @Named("jobStatus")
        public var jobStatus: Bluesky.AppBskyVideoDefsJobStatus

        public init(completedJobId: String, jobStatus: Bluesky.AppBskyVideoDefsJobStatus) {
            self.completedJobId = completedJobId
            self.jobStatus = jobStatus
        }
    }
}

extension Bluesky.API.App.Bsky.Video.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetJobStatus: Hashable, Sendable, JSON.Coded {
        @Named("jobStatus")
        public var jobStatus: Bluesky.AppBskyVideoDefsJobStatus

        public init(jobStatus: Bluesky.AppBskyVideoDefsJobStatus) {
            self.jobStatus = jobStatus
        }
    }
}

extension Bluesky.API.App.Bsky.Video.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetUploadLimits: Hashable, Sendable, JSON.Coded {
        @Named("canUpload")
        public var canUpload: Bool
        @Named("remainingDailyVideos")
        public var remainingDailyVideos: Int64?
        @Named("remainingDailyBytes")
        public var remainingDailyBytes: Int64?
        public var message: String?
        public var error: String?

        public init(canUpload: Bool, remainingDailyVideos: Int64? = nil, remainingDailyBytes: Int64? = nil, message: String? = nil, error: String? = nil) {
            self.canUpload = canUpload
            self.remainingDailyVideos = remainingDailyVideos
            self.remainingDailyBytes = remainingDailyBytes
            self.message = message
            self.error = error
        }
    }
}

extension Bluesky.API.App.Bsky.Video.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetUploadStatus: Hashable, Sendable, JSON.Coded {
        @Named("jobId")
        public var jobId: String
        @Named("partSizeBytes")
        public var partSizeBytes: Int64
        @Named("partCount")
        public var partCount: Int64
        @Named("receivedParts")
        public var receivedParts: [Int64]
        @Named("expiresAt")
        public var expiresAt: String
        public var state: Bluesky.API.App.Bsky.Video.Reply.GetUploadStatus.State
        @Named("completedJobId")
        public var completedJobId: String?
        @Named("jobStatus")
        public var jobStatus: Bluesky.AppBskyVideoDefsJobStatus?
        @Named("failureReason")
        public var failureReason: String?

        public init(
            jobId: String,
            partSizeBytes: Int64,
            partCount: Int64,
            receivedParts: [Int64],
            expiresAt: String,
            state: Bluesky.API.App.Bsky.Video.Reply.GetUploadStatus.State,
            completedJobId: String? = nil,
            jobStatus: Bluesky.AppBskyVideoDefsJobStatus? = nil,
            failureReason: String? = nil
        ) {
            self.jobId = jobId
            self.partSizeBytes = partSizeBytes
            self.partCount = partCount
            self.receivedParts = receivedParts
            self.expiresAt = expiresAt
            self.state = state
            self.completedJobId = completedJobId
            self.jobStatus = jobStatus
            self.failureReason = failureReason
        }
    }
}

extension Bluesky.API.App.Bsky.Video.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StartUpload: Hashable, Sendable, JSON.Coded {
        @Named("jobId")
        public var jobId: String
        @Named("partSizeBytes")
        public var partSizeBytes: Int64
        @Named("partCount")
        public var partCount: Int64
        @Named("expiresAt")
        public var expiresAt: String

        public init(jobId: String, partSizeBytes: Int64, partCount: Int64, expiresAt: String) {
            self.jobId = jobId
            self.partSizeBytes = partSizeBytes
            self.partCount = partCount
            self.expiresAt = expiresAt
        }
    }
}

extension Bluesky.API.App.Bsky.Video.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UploadPart: Hashable, Sendable, JSON.Coded {
        @Named("partNumber")
        public var partNumber: Int64
        @Named("sizeBytes")
        public var sizeBytes: Int64

        public init(partNumber: Int64, sizeBytes: Int64) {
            self.partNumber = partNumber
            self.sizeBytes = sizeBytes
        }
    }
}

extension Bluesky.API.App.Bsky.Video.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UploadVideo: Hashable, Sendable, JSON.Coded {
        @Named("jobStatus")
        public var jobStatus: Bluesky.AppBskyVideoDefsJobStatus

        public init(jobStatus: Bluesky.AppBskyVideoDefsJobStatus) {
            self.jobStatus = jobStatus
        }
    }
}

extension Bluesky.API.App.Bsky.Video.Reply.AbortUpload {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case aborted
        case completed
        case failed
        case expired
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "aborted": .aborted
                case "completed": .completed
                case "failed": .failed
                case "expired": .expired
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .aborted: "aborted"
            case .completed: "completed"
            case .failed: "failed"
            case .expired: "expired"
            case .other(let value): value
            }
        }
    }
}

extension Bluesky.API.App.Bsky.Video.Reply.GetUploadStatus {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case created
        case finishing
        case completed
        case failed
        case aborted
        case expired
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "created": .created
                case "finishing": .finishing
                case "completed": .completed
                case "failed": .failed
                case "aborted": .aborted
                case "expired": .expired
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .created: "created"
            case .finishing: "finishing"
            case .completed: "completed"
            case .failed: "failed"
            case .aborted: "aborted"
            case .expired: "expired"
            case .other(let value): value
            }
        }
    }
}
