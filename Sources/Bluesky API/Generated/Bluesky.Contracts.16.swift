public import Bluesky
public import Bluesky_API_Contracts_1
public import Bluesky_Types
public import Byte

extension Bluesky.Path.App.Bsky {
    public struct Video: Sendable {
        package let contract: BlueskyContracts.API
    }
}

extension Bluesky.Path.App.Bsky {
    public var video: Bluesky.Path.App.Bsky.Video { .init(contract: contract) }
}

extension Bluesky.Path.App.Bsky.Video {
    public func abortUpload(jobId: String) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Video.Reply.AbortUpload {
        try await self.contract.app.bsky.video.abortUpload(BlueskyContracts1.App.Bsky.Video.Request.AbortUpload(jobId: jobId))
    }

    public func finishUpload(jobId: String) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Video.Reply.FinishUpload {
        try await self.contract.app.bsky.video.finishUpload(BlueskyContracts1.App.Bsky.Video.Request.FinishUpload(jobId: jobId))
    }

    public func getJobStatus(jobId: String) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Video.Reply.GetJobStatus {
        try await self.contract.app.bsky.video.getJobStatus(BlueskyContracts1.App.Bsky.Video.Request.GetJobStatusQuery(jobId: jobId))
    }

    public func getUploadLimits() async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Video.Reply.GetUploadLimits { try await self.contract.app.bsky.video.getUploadLimits() }

    public func getUploadStatus(jobId: String) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Video.Reply.GetUploadStatus {
        try await self.contract.app.bsky.video.getUploadStatus(BlueskyContracts1.App.Bsky.Video.Request.GetUploadStatusQuery(jobId: jobId))
    }

    public func startUpload(
        sizeBytes: Int64,
        mimeType: String,
        name: String? = nil,
        durationMs: Int64? = nil,
        width: Int64? = nil,
        height: Int64? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Video.Reply.StartUpload {
        try await self.contract.app.bsky.video.startUpload(
            BlueskyContracts1.App.Bsky.Video.Request.StartUpload(sizeBytes: sizeBytes, mimeType: mimeType, name: name, durationMs: durationMs, width: width, height: height)
        )
    }

    public func uploadPart(_ query: BlueskyContracts1.App.Bsky.Video.Request.UploadPartQuery, _ request: [Byte]) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Video.Reply.UploadPart {
        try await self.contract.app.bsky.video.uploadPart(query, request)
    }

    public func uploadVideo(_ query: BlueskyContracts1.App.Bsky.Video.Request.UploadVideoQuery, _ request: [Byte]) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Video.Reply.UploadVideo {
        try await self.contract.app.bsky.video.uploadVideo(query, request)
    }
}
