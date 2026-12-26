public import Bluesky
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros
public import W3C_DID
import W3C_DID_JSON

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyVideoDefsJobStatus: Hashable, Sendable, JSON.Coded {
        @Named("jobId")
        public var jobId: String
        public var did: Coder::Coder.Text<W3C.DID>
        public var state: Bluesky.AppBskyVideoDefsJobStatus.State
        public var progress: Int64?
        public var blob: Bluesky.Blob?
        public var error: String?
        @Named("failureCode")
        public var failureCode: Bluesky.AppBskyVideoDefsJobStatus.FailureCode?
        public var message: String?

        public init(
            jobId: String,
            did: Coder::Coder.Text<W3C.DID>,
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

extension Bluesky.AppBskyVideoDefsJobStatus.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "JOB_STATE_CREATED": .jobStateCreated
            case "JOB_STATE_ENCODING": .jobStateEncoding
            case "JOB_STATE_ENCODED": .jobStateEncoded
            case "JOB_STATE_SCANNING": .jobStateScanning
            case "JOB_STATE_SCANNED": .jobStateScanned
            case "JOB_STATE_UPLOADING": .jobStateUploading
            case "JOB_STATE_UPLOADED": .jobStateUploaded
            case "JOB_STATE_COMPLETED": .jobStateCompleted
            case "JOB_STATE_FAILED": .jobStateFailed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .jobStateCreated: "JOB_STATE_CREATED"
        case .jobStateEncoding: "JOB_STATE_ENCODING"
        case .jobStateEncoded: "JOB_STATE_ENCODED"
        case .jobStateScanning: "JOB_STATE_SCANNING"
        case .jobStateScanned: "JOB_STATE_SCANNED"
        case .jobStateUploading: "JOB_STATE_UPLOADING"
        case .jobStateUploaded: "JOB_STATE_UPLOADED"
        case .jobStateCompleted: "JOB_STATE_COMPLETED"
        case .jobStateFailed: "JOB_STATE_FAILED"
        case .other(let value): value
        }
    }
}

extension Bluesky.AppBskyVideoDefsJobStatus.FailureCode {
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

    public var rawValue: String { description }

    public var description: String {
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

extension Bluesky.AppBskyVideoDefsJobStatus {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case jobStateCreated
        case jobStateEncoding
        case jobStateEncoded
        case jobStateScanning
        case jobStateScanned
        case jobStateUploading
        case jobStateUploaded
        case jobStateCompleted
        case jobStateFailed
        case other(String)
    }
}

extension Bluesky.AppBskyVideoDefsJobStatus {
    public enum FailureCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case validationFailure
        case encodingFailure
        case pdsUploadFailure
        case pdsUploadUnsupportedBlobSize
        case genericFailure
        case other(String)
    }
}
