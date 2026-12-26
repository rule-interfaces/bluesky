public import Bluesky
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneReportDefsHistoricalStats: Hashable, Sendable, JSON.Coded {
        public var date: String
        @Named("computedAt")
        public var computedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("pendingCount")
        public var pendingCount: Int64?
        @Named("closureTargetOverdueCount")
        public var closureTargetOverdueCount: Int64?
        @Named("closureTargetMetCount")
        public var closureTargetMetCount: Int64?
        @Named("closureTargetMissedCount")
        public var closureTargetMissedCount: Int64?
        @Named("closureTargetMetRate")
        public var closureTargetMetRate: Int64?
        @Named("closedCount")
        public var closedCount: Int64?
        @Named("actionedCount")
        public var actionedCount: Int64?
        @Named("acknowledgedCount")
        public var acknowledgedCount: Int64?
        @Named("escalatedCount")
        public var escalatedCount: Int64?
        @Named("inboundCount")
        public var inboundCount: Int64?
        @Named("labelActionCount")
        public var labelActionCount: Int64?
        @Named("tagActionCount")
        public var tagActionCount: Int64?
        @Named("takedownActionCount")
        public var takedownActionCount: Int64?
        @Named("ahtDurationSec")
        public var ahtDurationSec: Int64?
        @Named("ahtSampleCount")
        public var ahtSampleCount: Int64?
        @Named("resolutionDurationSec")
        public var resolutionDurationSec: Int64?
        @Named("resolutionSampleCount")
        public var resolutionSampleCount: Int64?
        @Named("actionRate")
        public var actionRate: Int64?
        @Named("avgHandlingTimeSec")
        public var avgHandlingTimeSec: Int64?
        @Named("avgResolutionTimeSec")
        public var avgResolutionTimeSec: Int64?

        public init(
            date: String,
            computedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            pendingCount: Int64? = nil,
            closureTargetOverdueCount: Int64? = nil,
            closureTargetMetCount: Int64? = nil,
            closureTargetMissedCount: Int64? = nil,
            closureTargetMetRate: Int64? = nil,
            closedCount: Int64? = nil,
            actionedCount: Int64? = nil,
            acknowledgedCount: Int64? = nil,
            escalatedCount: Int64? = nil,
            inboundCount: Int64? = nil,
            labelActionCount: Int64? = nil,
            tagActionCount: Int64? = nil,
            takedownActionCount: Int64? = nil,
            ahtDurationSec: Int64? = nil,
            ahtSampleCount: Int64? = nil,
            resolutionDurationSec: Int64? = nil,
            resolutionSampleCount: Int64? = nil,
            actionRate: Int64? = nil,
            avgHandlingTimeSec: Int64? = nil,
            avgResolutionTimeSec: Int64? = nil
        ) {
            self.date = date
            self.computedAt = computedAt
            self.pendingCount = pendingCount
            self.closureTargetOverdueCount = closureTargetOverdueCount
            self.closureTargetMetCount = closureTargetMetCount
            self.closureTargetMissedCount = closureTargetMissedCount
            self.closureTargetMetRate = closureTargetMetRate
            self.closedCount = closedCount
            self.actionedCount = actionedCount
            self.acknowledgedCount = acknowledgedCount
            self.escalatedCount = escalatedCount
            self.inboundCount = inboundCount
            self.labelActionCount = labelActionCount
            self.tagActionCount = tagActionCount
            self.takedownActionCount = takedownActionCount
            self.ahtDurationSec = ahtDurationSec
            self.ahtSampleCount = ahtSampleCount
            self.resolutionDurationSec = resolutionDurationSec
            self.resolutionSampleCount = resolutionSampleCount
            self.actionRate = actionRate
            self.avgHandlingTimeSec = avgHandlingTimeSec
            self.avgResolutionTimeSec = avgResolutionTimeSec
        }
    }
}
