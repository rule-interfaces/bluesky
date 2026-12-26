#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Bluesky_API_Contracts_2
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("BlueskyContracts2.Chat.Bsky.Actor.DeleteAccount.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Chat.Bsky.Actor.DeleteAccount.route) }
            Self.record("BlueskyContracts2.Chat.Bsky.Actor.ExportAccountData.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Chat.Bsky.Actor.ExportAccountData.route) }
            Self.record("BlueskyContracts2.Chat.Bsky.Actor.GetStatus.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Chat.Bsky.Actor.GetStatus.route) }
            Self.record("BlueskyContracts2.Chat.Bsky.Convo.AcceptConvo.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Chat.Bsky.Convo.AcceptConvo.route) }
            Self.record("BlueskyContracts2.Chat.Bsky.Convo.AddReaction.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Chat.Bsky.Convo.AddReaction.route) }
            Self.record("BlueskyContracts2.Chat.Bsky.Convo.DeleteMessageForSelf.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Chat.Bsky.Convo.DeleteMessageForSelf.route) }
            Self.record("BlueskyContracts2.Chat.Bsky.Convo.GetConvo.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Chat.Bsky.Convo.GetConvo.route) }
            Self.record("BlueskyContracts2.Chat.Bsky.Convo.GetConvoAvailability.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Chat.Bsky.Convo.GetConvoAvailability.route) }
            Self.record("BlueskyContracts2.Chat.Bsky.Convo.GetConvoForMembers.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Chat.Bsky.Convo.GetConvoForMembers.route) }
            Self.record("BlueskyContracts2.Chat.Bsky.Convo.GetConvoMembers.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Chat.Bsky.Convo.GetConvoMembers.route) }
            Self.record("BlueskyContracts2.Chat.Bsky.Convo.GetLog.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Chat.Bsky.Convo.GetLog.route) }
            Self.record("BlueskyContracts2.Chat.Bsky.Convo.GetMessages.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Chat.Bsky.Convo.GetMessages.route) }
            Self.record("BlueskyContracts2.Chat.Bsky.Convo.GetUnreadCounts.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Chat.Bsky.Convo.GetUnreadCounts.route) }
            Self.record("BlueskyContracts2.Chat.Bsky.Convo.LeaveConvo.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Chat.Bsky.Convo.LeaveConvo.route) }
            Self.record("BlueskyContracts2.Chat.Bsky.Convo.ListConvoRequests.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Chat.Bsky.Convo.ListConvoRequests.route) }
            Self.record("BlueskyContracts2.Chat.Bsky.Convo.ListConvos.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Chat.Bsky.Convo.ListConvos.route) }
            Self.record("BlueskyContracts2.Chat.Bsky.Convo.LockConvo.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Chat.Bsky.Convo.LockConvo.route) }
            Self.record("BlueskyContracts2.Chat.Bsky.Convo.MuteConvo.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Chat.Bsky.Convo.MuteConvo.route) }
            Self.record("BlueskyContracts2.Chat.Bsky.Convo.RemoveReaction.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Chat.Bsky.Convo.RemoveReaction.route) }
            Self.record("BlueskyContracts2.Chat.Bsky.Convo.SendMessage.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Chat.Bsky.Convo.SendMessage.route) }
            Self.record("BlueskyContracts2.Chat.Bsky.Convo.SendMessageBatch.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Chat.Bsky.Convo.SendMessageBatch.route) }
            Self.record("BlueskyContracts2.Chat.Bsky.Convo.UnlockConvo.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Chat.Bsky.Convo.UnlockConvo.route) }
            Self.record("BlueskyContracts2.Chat.Bsky.Convo.UnmuteConvo.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Chat.Bsky.Convo.UnmuteConvo.route) }
            Self.record("BlueskyContracts2.Chat.Bsky.Convo.UpdateAllRead.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Chat.Bsky.Convo.UpdateAllRead.route) }
            Self.record("BlueskyContracts2.Chat.Bsky.Convo.UpdateRead.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Chat.Bsky.Convo.UpdateRead.route) }
            Self.record("BlueskyContracts2.Chat.Bsky.Group.AddMembers.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Chat.Bsky.Group.AddMembers.route) }
            Self.record("BlueskyContracts2.Chat.Bsky.Group.ApproveJoinRequest.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Chat.Bsky.Group.ApproveJoinRequest.route) }
            Self.record("BlueskyContracts2.Chat.Bsky.Group.CreateGroup.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Chat.Bsky.Group.CreateGroup.route) }
            Self.record("BlueskyContracts2.Chat.Bsky.Group.CreateJoinLink.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Chat.Bsky.Group.CreateJoinLink.route) }
            Self.record("BlueskyContracts2.Chat.Bsky.Group.DisableJoinLink.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Chat.Bsky.Group.DisableJoinLink.route) }
            Self.record("BlueskyContracts2.Chat.Bsky.Group.EditGroup.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Chat.Bsky.Group.EditGroup.route) }
            Self.record("BlueskyContracts2.Chat.Bsky.Group.EditJoinLink.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Chat.Bsky.Group.EditJoinLink.route) }
            Self.record("BlueskyContracts2.Chat.Bsky.Group.EnableJoinLink.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Chat.Bsky.Group.EnableJoinLink.route) }
            Self.record("BlueskyContracts2.Chat.Bsky.Group.GetJoinLinkPreviews.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Chat.Bsky.Group.GetJoinLinkPreviews.route) }
            Self.record("BlueskyContracts2.Chat.Bsky.Group.ListJoinRequests.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Chat.Bsky.Group.ListJoinRequests.route) }
            Self.record("BlueskyContracts2.Chat.Bsky.Group.ListMutualGroups.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Chat.Bsky.Group.ListMutualGroups.route) }
            Self.record("BlueskyContracts2.Chat.Bsky.Group.RejectJoinRequest.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Chat.Bsky.Group.RejectJoinRequest.route) }
            Self.record("BlueskyContracts2.Chat.Bsky.Group.RemoveMembers.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Chat.Bsky.Group.RemoveMembers.route) }
            Self.record("BlueskyContracts2.Chat.Bsky.Group.RequestJoin.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Chat.Bsky.Group.RequestJoin.route) }
            Self.record("BlueskyContracts2.Chat.Bsky.Group.UpdateJoinRequestsRead.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Chat.Bsky.Group.UpdateJoinRequestsRead.route) }
            Self.record("BlueskyContracts2.Chat.Bsky.Group.WithdrawJoinRequest.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Chat.Bsky.Group.WithdrawJoinRequest.route) }
            Self.record("BlueskyContracts2.Chat.Bsky.Moderation.GetActorMetadata.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Chat.Bsky.Moderation.GetActorMetadata.route) }
            Self.record("BlueskyContracts2.Chat.Bsky.Moderation.GetConvo.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Chat.Bsky.Moderation.GetConvo.route) }
            Self.record("BlueskyContracts2.Chat.Bsky.Moderation.GetConvoMembers.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Chat.Bsky.Moderation.GetConvoMembers.route) }
            Self.record("BlueskyContracts2.Chat.Bsky.Moderation.GetConvos.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Chat.Bsky.Moderation.GetConvos.route) }
            Self.record("BlueskyContracts2.Chat.Bsky.Moderation.GetMessageContext.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Chat.Bsky.Moderation.GetMessageContext.route) }
            Self.record("BlueskyContracts2.Chat.Bsky.Moderation.UpdateActorAccess.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Chat.Bsky.Moderation.UpdateActorAccess.route) }
            Self.record("BlueskyContracts2.Chat.Bsky.Notification.GetPreferences.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Chat.Bsky.Notification.GetPreferences.route) }
            Self.record("BlueskyContracts2.Chat.Bsky.Notification.PutPreferences.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Chat.Bsky.Notification.PutPreferences.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Admin.DeleteAccount.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Admin.DeleteAccount.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("BlueskyContracts2.Com.Atproto.Admin.DisableAccountInvites.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Admin.DisableAccountInvites.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Admin.DisableInviteCodes.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Admin.DisableInviteCodes.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Admin.EnableAccountInvites.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Admin.EnableAccountInvites.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Admin.GetAccountInfo.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Admin.GetAccountInfo.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Admin.GetAccountInfos.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Admin.GetAccountInfos.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Admin.GetInviteCodes.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Admin.GetInviteCodes.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Admin.GetSubjectStatus.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Admin.GetSubjectStatus.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Admin.SearchAccounts.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Admin.SearchAccounts.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Admin.SendEmail.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Admin.SendEmail.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Admin.UpdateAccountEmail.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Admin.UpdateAccountEmail.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Admin.UpdateAccountHandle.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Admin.UpdateAccountHandle.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Admin.UpdateAccountPassword.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Admin.UpdateAccountPassword.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Admin.UpdateAccountSigningKey.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Admin.UpdateAccountSigningKey.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Admin.UpdateSubjectStatus.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Admin.UpdateSubjectStatus.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Identity.GetRecommendedDidCredentials.route", expected: 3) {
                Benchmark.consume(BlueskyContracts2.Com.Atproto.Identity.GetRecommendedDidCredentials.route)
            }
            Self.record("BlueskyContracts2.Com.Atproto.Identity.RefreshIdentity.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Identity.RefreshIdentity.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Identity.RequestPlcOperationSignature.route", expected: 3) {
                Benchmark.consume(BlueskyContracts2.Com.Atproto.Identity.RequestPlcOperationSignature.route)
            }
            Self.record("BlueskyContracts2.Com.Atproto.Identity.ResolveDid.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Identity.ResolveDid.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Identity.ResolveHandle.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Identity.ResolveHandle.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Identity.ResolveIdentity.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Identity.ResolveIdentity.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Identity.SignPlcOperation.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Identity.SignPlcOperation.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Identity.SubmitPlcOperation.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Identity.SubmitPlcOperation.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Identity.UpdateHandle.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Identity.UpdateHandle.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Label.QueryLabels.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Label.QueryLabels.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Lexicon.ResolveLexicon.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Lexicon.ResolveLexicon.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Managedspace.CheckAccess.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Managedspace.CheckAccess.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Memberspace.ListMembers.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Memberspace.ListMembers.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Memberspace.PutMembers.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Memberspace.PutMembers.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Memberspace.RemoveMembers.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Memberspace.RemoveMembers.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Moderation.CreateReport.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Moderation.CreateReport.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Repo.ApplyWrites.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Repo.ApplyWrites.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Repo.CreateRecord.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Repo.CreateRecord.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Repo.DeleteRecord.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Repo.DeleteRecord.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Repo.DescribeRepo.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Repo.DescribeRepo.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Repo.GetRecord.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Repo.GetRecord.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Repo.ImportRepo.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Repo.ImportRepo.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Repo.ListMissingBlobs.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Repo.ListMissingBlobs.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Repo.ListRecords.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Repo.ListRecords.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Repo.PutRecord.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Repo.PutRecord.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Repo.UploadBlob.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Repo.UploadBlob.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Server.ActivateAccount.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Server.ActivateAccount.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Server.CheckAccountStatus.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Server.CheckAccountStatus.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Server.ConfirmEmail.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Server.ConfirmEmail.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Server.CreateAccount.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Server.CreateAccount.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Server.CreateAppPassword.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Server.CreateAppPassword.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Server.CreateInviteCode.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Server.CreateInviteCode.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Server.CreateInviteCodes.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Server.CreateInviteCodes.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Server.CreateSession.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Server.CreateSession.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Server.DeactivateAccount.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Server.DeactivateAccount.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Server.DeleteAccount.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Server.DeleteAccount.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("BlueskyContracts2.Com.Atproto.Server.DeleteSession.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Server.DeleteSession.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Server.DescribeServer.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Server.DescribeServer.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Server.GetAccountInviteCodes.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Server.GetAccountInviteCodes.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Server.GetServiceAuth.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Server.GetServiceAuth.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Server.GetSession.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Server.GetSession.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Server.ListAppPasswords.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Server.ListAppPasswords.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Server.RefreshSession.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Server.RefreshSession.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Server.RequestAccountDelete.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Server.RequestAccountDelete.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Server.RequestEmailConfirmation.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Server.RequestEmailConfirmation.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Server.RequestEmailUpdate.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Server.RequestEmailUpdate.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Server.RequestPasswordReset.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Server.RequestPasswordReset.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Server.ReserveKemKey.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Server.ReserveKemKey.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Server.ReserveSigningKey.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Server.ReserveSigningKey.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Server.ResetPassword.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Server.ResetPassword.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Server.RevokeAppPassword.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Server.RevokeAppPassword.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Server.UpdateEmail.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Server.UpdateEmail.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Space.ApplyWrites.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Space.ApplyWrites.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Space.AuthorizeSpaceSync.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Space.AuthorizeSpaceSync.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Space.ClearRecords.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Space.ClearRecords.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Space.ConfirmRegistration.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Space.ConfirmRegistration.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Space.CreateRecord.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Space.CreateRecord.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Space.CreateSpace.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Space.CreateSpace.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Space.DeleteRecord.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Space.DeleteRecord.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Space.DeleteSpace.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Space.DeleteSpace.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Space.ExportSpaceMeta.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Space.ExportSpaceMeta.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Space.GetBlob.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Space.GetBlob.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Space.GetDelegationToken.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Space.GetDelegationToken.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Space.GetLatestCommit.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Space.GetLatestCommit.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Space.GetRecord.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Space.GetRecord.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Space.GetRepo.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Space.GetRepo.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Space.GetSpace.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Space.GetSpace.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Space.ImportRepo.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Space.ImportRepo.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Space.ImportSpaceMeta.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Space.ImportSpaceMeta.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Space.ListBlobs.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Space.ListBlobs.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Space.ListRecords.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Space.ListRecords.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Space.ListRepoOps.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Space.ListRepoOps.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Space.ListSpaces.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Space.ListSpaces.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Space.ListWriters.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Space.ListWriters.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Space.NotifyCredentialsRevoked.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Space.NotifyCredentialsRevoked.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Space.NotifyRepoUpdate.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Space.NotifyRepoUpdate.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Space.NotifySpaceUpdate.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Space.NotifySpaceUpdate.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Space.PutRecord.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Space.PutRecord.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Space.RemoveWriter.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Space.RemoveWriter.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Space.UpdateSpace.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Space.UpdateSpace.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Sync.GetBlob.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Sync.GetBlob.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Sync.GetBlocks.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Sync.GetBlocks.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Sync.GetCheckout.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Sync.GetCheckout.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Sync.GetHead.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Sync.GetHead.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Sync.GetHostStatus.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Sync.GetHostStatus.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Sync.GetLatestCommit.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Sync.GetLatestCommit.route) }
        }

        @Test
        func `Routes 4`() {
            Self.record("BlueskyContracts2.Com.Atproto.Sync.GetRecord.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Sync.GetRecord.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Sync.GetRepo.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Sync.GetRepo.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Sync.GetRepoStatus.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Sync.GetRepoStatus.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Sync.ListBlobs.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Sync.ListBlobs.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Sync.ListHosts.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Sync.ListHosts.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Sync.ListRepos.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Sync.ListRepos.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Sync.ListReposByCollection.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Sync.ListReposByCollection.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Sync.NotifyOfUpdate.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Sync.NotifyOfUpdate.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Sync.RequestCrawl.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Sync.RequestCrawl.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Temp.AddReservedHandle.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Temp.AddReservedHandle.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Temp.CheckHandleAvailability.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Temp.CheckHandleAvailability.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Temp.CheckSignupQueue.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Temp.CheckSignupQueue.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Temp.DereferenceScope.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Temp.DereferenceScope.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Temp.FetchLabels.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Temp.FetchLabels.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Temp.RequestPhoneVerification.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Temp.RequestPhoneVerification.route) }
            Self.record("BlueskyContracts2.Com.Atproto.Temp.RevokeAccountCredentials.route", expected: 3) { Benchmark.consume(BlueskyContracts2.Com.Atproto.Temp.RevokeAccountCredentials.route) }
        }
    }
#endif
