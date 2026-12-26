extension BlueskyContracts1.App.Bsky.Video.Reply.StartUpload {
    public func offset(of number: Int64) -> Int64 {
        Swift.max(number - 1, 0) * partSizeBytes
    }

    public func length(of number: Int64, in total: Int64) -> Int64 {
        Swift.min(partSizeBytes, Swift.max(total - offset(of: number), 0))
    }
}
