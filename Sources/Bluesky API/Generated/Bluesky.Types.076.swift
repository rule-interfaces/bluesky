import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyVideoDefsJobStatus: Hashable, Sendable, JSON.Coded {
        @Named("jobId")
        public var jobId: String
        public var did: String
        public var state: Bluesky.AppBskyVideoDefsJobStatus.State
        public var progress: Int64?
        public var blob: Bluesky.Blob?
        public var error: String?
        @Named("failureCode")
        public var failureCode: Bluesky.AppBskyVideoDefsJobStatus.FailureCode?
        public var message: String?

        public init(
            jobId: String,
            did: String,
            state: Bluesky.AppBskyVideoDefsJobStatus.State,
            progress: Int64? = nil,
            blob: Bluesky.Blob? = nil,
            error: String? = nil,
            failureCode: Bluesky.AppBskyVideoDefsJobStatus.FailureCode? = nil,
            message: String? = nil
        ) {
            self.jobId = jobId
            self.did = did
            self.state = state
            self.progress = progress
            self.blob = blob
            self.error = error
            self.failureCode = failureCode
            self.message = message
        }
    }
}

extension Bluesky.AppBskyVideoDefsJobStatus {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case jOBSTATECREATED
        case jOBSTATEENCODING
        case jOBSTATEENCODED
        case jOBSTATESCANNING
        case jOBSTATESCANNED
        case jOBSTATEUPLOADING
        case jOBSTATEUPLOADED
        case jOBSTATECOMPLETED
        case jOBSTATEFAILED
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "JOB_STATE_CREATED": .jOBSTATECREATED
                case "JOB_STATE_ENCODING": .jOBSTATEENCODING
                case "JOB_STATE_ENCODED": .jOBSTATEENCODED
                case "JOB_STATE_SCANNING": .jOBSTATESCANNING
                case "JOB_STATE_SCANNED": .jOBSTATESCANNED
                case "JOB_STATE_UPLOADING": .jOBSTATEUPLOADING
                case "JOB_STATE_UPLOADED": .jOBSTATEUPLOADED
                case "JOB_STATE_COMPLETED": .jOBSTATECOMPLETED
                case "JOB_STATE_FAILED": .jOBSTATEFAILED
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .jOBSTATECREATED: "JOB_STATE_CREATED"
            case .jOBSTATEENCODING: "JOB_STATE_ENCODING"
            case .jOBSTATEENCODED: "JOB_STATE_ENCODED"
            case .jOBSTATESCANNING: "JOB_STATE_SCANNING"
            case .jOBSTATESCANNED: "JOB_STATE_SCANNED"
            case .jOBSTATEUPLOADING: "JOB_STATE_UPLOADING"
            case .jOBSTATEUPLOADED: "JOB_STATE_UPLOADED"
            case .jOBSTATECOMPLETED: "JOB_STATE_COMPLETED"
            case .jOBSTATEFAILED: "JOB_STATE_FAILED"
            case .other(let value): value
            }
        }
    }
}

extension Bluesky.AppBskyVideoDefsJobStatus {
    public enum FailureCode: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case validationFailure
        case encodingFailure
        case pdsUploadFailure
        case pdsUploadUnsupportedBlobSize
        case genericFailure
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "validation_failure": .validationFailure
                case "encoding_failure": .encodingFailure
                case "pds_upload_failure": .pdsUploadFailure
                case "pds_upload_unsupported_blob_size": .pdsUploadUnsupportedBlobSize
                case "generic_failure": .genericFailure
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .validationFailure: "validation_failure"
            case .encodingFailure: "encoding_failure"
            case .pdsUploadFailure: "pds_upload_failure"
            case .pdsUploadUnsupportedBlobSize: "pds_upload_unsupported_blob_size"
            case .genericFailure: "generic_failure"
            case .other(let value): value
            }
        }
    }
}
