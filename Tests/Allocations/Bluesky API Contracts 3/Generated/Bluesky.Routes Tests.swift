#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Bluesky_API_Contracts_3
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("BlueskyContracts3.Tools.Ozone.Communication.CreateTemplate.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Communication.CreateTemplate.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Communication.DeleteTemplate.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Communication.DeleteTemplate.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Communication.ListTemplates.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Communication.ListTemplates.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Communication.UpdateTemplate.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Communication.UpdateTemplate.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Hosting.GetAccountHistory.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Hosting.GetAccountHistory.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Inbox.AckPushNotifications.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Inbox.AckPushNotifications.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Inbox.AppealActionedSubject.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Inbox.AppealActionedSubject.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Inbox.ClaimPushNotifications.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Inbox.ClaimPushNotifications.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Inbox.GetAccountStatus.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Inbox.GetAccountStatus.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Inbox.GetActionedSubject.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Inbox.GetActionedSubject.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Inbox.GetNotificationPreferences.route", expected: 3) {
                Benchmark.consume(BlueskyContracts3.Tools.Ozone.Inbox.GetNotificationPreferences.route)
            }
            Self.record("BlueskyContracts3.Tools.Ozone.Inbox.GetPushPreference.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Inbox.GetPushPreference.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Inbox.GetReport.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Inbox.GetReport.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Inbox.GetUnreadCount.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Inbox.GetUnreadCount.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Inbox.ListActionedSubjects.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Inbox.ListActionedSubjects.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Inbox.ListNotifications.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Inbox.ListNotifications.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Inbox.ListReports.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Inbox.ListReports.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Inbox.PutNotificationPreferences.route", expected: 3) {
                Benchmark.consume(BlueskyContracts3.Tools.Ozone.Inbox.PutNotificationPreferences.route)
            }
            Self.record("BlueskyContracts3.Tools.Ozone.Inbox.UpdateSeen.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Inbox.UpdateSeen.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Moderation.CancelScheduledActions.route", expected: 3) {
                Benchmark.consume(BlueskyContracts3.Tools.Ozone.Moderation.CancelScheduledActions.route)
            }
            Self.record("BlueskyContracts3.Tools.Ozone.Moderation.EmitEvent.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Moderation.EmitEvent.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Moderation.EmitEvents.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Moderation.EmitEvents.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Moderation.GetAccountPreferences.route", expected: 3) {
                Benchmark.consume(BlueskyContracts3.Tools.Ozone.Moderation.GetAccountPreferences.route)
            }
            Self.record("BlueskyContracts3.Tools.Ozone.Moderation.GetAccountTimeline.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Moderation.GetAccountTimeline.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Moderation.GetEvent.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Moderation.GetEvent.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Moderation.GetRecord.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Moderation.GetRecord.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Moderation.GetRecords.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Moderation.GetRecords.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Moderation.GetRepo.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Moderation.GetRepo.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Moderation.GetReporterStats.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Moderation.GetReporterStats.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Moderation.GetRepos.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Moderation.GetRepos.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Moderation.GetSubjects.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Moderation.GetSubjects.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Moderation.ListScheduledActions.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Moderation.ListScheduledActions.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Moderation.QueryEvents.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Moderation.QueryEvents.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Moderation.QueryStatuses.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Moderation.QueryStatuses.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Moderation.ScheduleAction.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Moderation.ScheduleAction.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Moderation.SearchRepos.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Moderation.SearchRepos.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Queue.AssignModerator.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Queue.AssignModerator.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Queue.CreateQueue.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Queue.CreateQueue.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Queue.DeleteQueue.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Queue.DeleteQueue.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Queue.GetAssignments.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Queue.GetAssignments.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Queue.ListQueues.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Queue.ListQueues.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Queue.RouteReports.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Queue.RouteReports.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Queue.UnassignModerator.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Queue.UnassignModerator.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Queue.UpdateQueue.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Queue.UpdateQueue.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Report.AssignModerator.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Report.AssignModerator.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Report.CloseReports.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Report.CloseReports.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Report.CreateActivity.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Report.CreateActivity.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Report.GetAssignments.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Report.GetAssignments.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Report.GetHistoricalStats.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Report.GetHistoricalStats.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Report.GetLatestReport.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Report.GetLatestReport.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("BlueskyContracts3.Tools.Ozone.Report.GetLiveStats.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Report.GetLiveStats.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Report.GetReport.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Report.GetReport.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Report.GetStatGroupDetails.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Report.GetStatGroupDetails.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Report.ListActivities.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Report.ListActivities.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Report.QueryActivities.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Report.QueryActivities.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Report.QueryModeratorActivity.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Report.QueryModeratorActivity.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Report.QueryReports.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Report.QueryReports.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Report.ReassignQueue.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Report.ReassignQueue.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Report.RefreshStats.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Report.RefreshStats.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Report.UnassignModerator.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Report.UnassignModerator.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Safelink.AddRule.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Safelink.AddRule.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Safelink.QueryEvents.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Safelink.QueryEvents.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Safelink.QueryRules.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Safelink.QueryRules.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Safelink.RemoveRule.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Safelink.RemoveRule.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Safelink.SyncSource.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Safelink.SyncSource.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Safelink.UpdateRule.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Safelink.UpdateRule.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Server.GetCapabilities.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Server.GetCapabilities.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Server.GetConfig.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Server.GetConfig.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Set.AddValues.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Set.AddValues.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Set.DeleteSet.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Set.DeleteSet.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Set.DeleteValues.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Set.DeleteValues.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Set.GetValues.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Set.GetValues.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Set.QuerySets.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Set.QuerySets.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Set.UpsertSet.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Set.UpsertSet.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Setting.ListOptions.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Setting.ListOptions.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Setting.RemoveOptions.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Setting.RemoveOptions.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Setting.UpsertOption.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Setting.UpsertOption.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Signature.FindCorrelation.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Signature.FindCorrelation.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Signature.FindRelatedAccounts.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Signature.FindRelatedAccounts.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Signature.SearchAccounts.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Signature.SearchAccounts.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Team.AddMember.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Team.AddMember.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Team.DeleteMember.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Team.DeleteMember.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Team.ListMembers.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Team.ListMembers.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Team.ListOnlineMembers.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Team.ListOnlineMembers.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Team.UpdateMember.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Team.UpdateMember.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Verification.GrantVerifications.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Verification.GrantVerifications.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Verification.ListVerifications.route", expected: 3) { Benchmark.consume(BlueskyContracts3.Tools.Ozone.Verification.ListVerifications.route) }
            Self.record("BlueskyContracts3.Tools.Ozone.Verification.RevokeVerifications.route", expected: 3) {
                Benchmark.consume(BlueskyContracts3.Tools.Ozone.Verification.RevokeVerifications.route)
            }
        }
    }
#endif
