public import JSON

extension Bluesky.Path {
    public struct Chat: Sendable {
        let contract: Bluesky.API
        public var bsky: Bluesky.Path.Chat.Bsky { .init(contract: contract) }

        public struct Bsky: Sendable {
            let contract: Bluesky.API
            public var actor: Bluesky.Path.Chat.Bsky.Actor { .init(contract: contract) }
            public var convo: Bluesky.Path.Chat.Bsky.Convo { .init(contract: contract) }
            public var group: Bluesky.Path.Chat.Bsky.Group { .init(contract: contract) }
            public var moderation: Bluesky.Path.Chat.Bsky.Moderation { .init(contract: contract) }
            public var notification: Bluesky.Path.Chat.Bsky.Notification { .init(contract: contract) }

            public struct Actor: Sendable {
                let contract: Bluesky.API
                public func deleteAccount() async throws(Bluesky.Failure) -> JSON { try await self.contract.chat.bsky.actor.deleteAccount() }
                public func exportAccountData() async throws(Bluesky.Failure) -> String { try await self.contract.chat.bsky.actor.exportAccountData() }
                public func getStatus() async throws(Bluesky.Failure) -> Bluesky.API.Chat.Bsky.Actor.Reply.GetStatus { try await self.contract.chat.bsky.actor.getStatus() }
            }

            public struct Convo: Sendable {
                let contract: Bluesky.API
                public func acceptConvo(convoId: String) async throws(Bluesky.Failure) -> Bluesky.API.Chat.Bsky.Convo.Reply.AcceptConvo {
                    try await self.contract.chat.bsky.convo.acceptConvo(Bluesky.API.Chat.Bsky.Convo.Request.AcceptConvo(convoId: convoId))
                }
                public func addReaction(convoId: String, messageId: String, value: String) async throws(Bluesky.Failure) -> Bluesky.API.Chat.Bsky.Convo.Reply.AddReaction {
                    try await self.contract.chat.bsky.convo.addReaction(Bluesky.API.Chat.Bsky.Convo.Request.AddReaction(convoId: convoId, messageId: messageId, value: value))
                }
                public func deleteMessageForSelf(convoId: String, messageId: String) async throws(Bluesky.Failure) -> Bluesky.ChatBskyConvoDefsDeletedMessageView {
                    try await self.contract.chat.bsky.convo.deleteMessageForSelf(Bluesky.API.Chat.Bsky.Convo.Request.DeleteMessageForSelf(convoId: convoId, messageId: messageId))
                }
                public func getConvo(convoId: String) async throws(Bluesky.Failure) -> Bluesky.API.Chat.Bsky.Convo.Reply.GetConvo {
                    try await self.contract.chat.bsky.convo.getConvo(Bluesky.API.Chat.Bsky.Convo.Request.GetConvoQuery(convoId: convoId))
                }
                public func getConvoAvailability(members: [String]) async throws(Bluesky.Failure) -> Bluesky.API.Chat.Bsky.Convo.Reply.GetConvoAvailability {
                    try await self.contract.chat.bsky.convo.getConvoAvailability(Bluesky.API.Chat.Bsky.Convo.Request.GetConvoAvailabilityQuery(members: members))
                }
                public func getConvoForMembers(members: [String]) async throws(Bluesky.Failure) -> Bluesky.API.Chat.Bsky.Convo.Reply.GetConvoForMembers {
                    try await self.contract.chat.bsky.convo.getConvoForMembers(Bluesky.API.Chat.Bsky.Convo.Request.GetConvoForMembersQuery(members: members))
                }
                public func getConvoMembers(convoId: String, limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.Chat.Bsky.Convo.Reply.GetConvoMembers {
                    try await self.contract.chat.bsky.convo.getConvoMembers(Bluesky.API.Chat.Bsky.Convo.Request.GetConvoMembersQuery(convoId: convoId, limit: limit, cursor: cursor))
                }
                public func getLog(cursor: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.Chat.Bsky.Convo.Reply.GetLog {
                    try await self.contract.chat.bsky.convo.getLog(Bluesky.API.Chat.Bsky.Convo.Request.GetLogQuery(cursor: cursor))
                }
                public func getMessages(convoId: String, limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.Chat.Bsky.Convo.Reply.GetMessages {
                    try await self.contract.chat.bsky.convo.getMessages(Bluesky.API.Chat.Bsky.Convo.Request.GetMessagesQuery(convoId: convoId, limit: limit, cursor: cursor))
                }
                public func getUnreadCounts(includeGroupChats: Bool? = nil) async throws(Bluesky.Failure) -> Bluesky.API.Chat.Bsky.Convo.Reply.GetUnreadCounts {
                    try await self.contract.chat.bsky.convo.getUnreadCounts(Bluesky.API.Chat.Bsky.Convo.Request.GetUnreadCountsQuery(includeGroupChats: includeGroupChats))
                }
                public func leaveConvo(convoId: String) async throws(Bluesky.Failure) -> Bluesky.API.Chat.Bsky.Convo.Reply.LeaveConvo {
                    try await self.contract.chat.bsky.convo.leaveConvo(Bluesky.API.Chat.Bsky.Convo.Request.LeaveConvo(convoId: convoId))
                }
                public func listConvoRequests(limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.Chat.Bsky.Convo.Reply.ListConvoRequests {
                    try await self.contract.chat.bsky.convo.listConvoRequests(Bluesky.API.Chat.Bsky.Convo.Request.ListConvoRequestsQuery(limit: limit, cursor: cursor))
                }
                public func listConvos(
                    limit: Int64? = nil,
                    cursor: String? = nil,
                    readState: String? = nil,
                    status: String? = nil,
                    kind: String? = nil,
                    lockStatus: String? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Chat.Bsky.Convo.Reply.ListConvos {
                    try await self.contract.chat.bsky.convo.listConvos(
                        Bluesky.API.Chat.Bsky.Convo.Request.ListConvosQuery(limit: limit, cursor: cursor, readState: readState, status: status, kind: kind, lockStatus: lockStatus)
                    )
                }
                public func lockConvo(convoId: String) async throws(Bluesky.Failure) -> Bluesky.API.Chat.Bsky.Convo.Reply.LockConvo {
                    try await self.contract.chat.bsky.convo.lockConvo(Bluesky.API.Chat.Bsky.Convo.Request.LockConvo(convoId: convoId))
                }
                public func muteConvo(convoId: String) async throws(Bluesky.Failure) -> Bluesky.API.Chat.Bsky.Convo.Reply.MuteConvo {
                    try await self.contract.chat.bsky.convo.muteConvo(Bluesky.API.Chat.Bsky.Convo.Request.MuteConvo(convoId: convoId))
                }
                public func removeReaction(convoId: String, messageId: String, value: String) async throws(Bluesky.Failure) -> Bluesky.API.Chat.Bsky.Convo.Reply.RemoveReaction {
                    try await self.contract.chat.bsky.convo.removeReaction(Bluesky.API.Chat.Bsky.Convo.Request.RemoveReaction(convoId: convoId, messageId: messageId, value: value))
                }
                public func sendMessage(convoId: String, message: Bluesky.ChatBskyConvoDefsMessageInput) async throws(Bluesky.Failure) -> Bluesky.ChatBskyConvoDefsMessageView {
                    try await self.contract.chat.bsky.convo.sendMessage(Bluesky.API.Chat.Bsky.Convo.Request.SendMessage(convoId: convoId, message: message))
                }
                public func sendMessageBatch(items: [Bluesky.ChatBskyConvoSendMessageBatchBatchItem]) async throws(Bluesky.Failure) -> Bluesky.API.Chat.Bsky.Convo.Reply.SendMessageBatch {
                    try await self.contract.chat.bsky.convo.sendMessageBatch(Bluesky.API.Chat.Bsky.Convo.Request.SendMessageBatch(items: items))
                }
                public func unlockConvo(convoId: String) async throws(Bluesky.Failure) -> Bluesky.API.Chat.Bsky.Convo.Reply.UnlockConvo {
                    try await self.contract.chat.bsky.convo.unlockConvo(Bluesky.API.Chat.Bsky.Convo.Request.UnlockConvo(convoId: convoId))
                }
                public func unmuteConvo(convoId: String) async throws(Bluesky.Failure) -> Bluesky.API.Chat.Bsky.Convo.Reply.UnmuteConvo {
                    try await self.contract.chat.bsky.convo.unmuteConvo(Bluesky.API.Chat.Bsky.Convo.Request.UnmuteConvo(convoId: convoId))
                }
                public func updateAllRead(status: Bluesky.API.Chat.Bsky.Convo.Request.UpdateAllRead.Status? = nil) async throws(Bluesky.Failure) -> Bluesky.API.Chat.Bsky.Convo.Reply.UpdateAllRead {
                    try await self.contract.chat.bsky.convo.updateAllRead(Bluesky.API.Chat.Bsky.Convo.Request.UpdateAllRead(status: status))
                }
                public func updateRead(convoId: String, messageId: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.Chat.Bsky.Convo.Reply.UpdateRead {
                    try await self.contract.chat.bsky.convo.updateRead(Bluesky.API.Chat.Bsky.Convo.Request.UpdateRead(convoId: convoId, messageId: messageId))
                }
            }

            public struct Group: Sendable {
                let contract: Bluesky.API
                public func addMembers(convoId: String, members: [String]) async throws(Bluesky.Failure) -> Bluesky.API.Chat.Bsky.Group.Reply.AddMembers {
                    try await self.contract.chat.bsky.group.addMembers(Bluesky.API.Chat.Bsky.Group.Request.AddMembers(convoId: convoId, members: members))
                }
                public func approveJoinRequest(convoId: String, member: String) async throws(Bluesky.Failure) -> Bluesky.API.Chat.Bsky.Group.Reply.ApproveJoinRequest {
                    try await self.contract.chat.bsky.group.approveJoinRequest(Bluesky.API.Chat.Bsky.Group.Request.ApproveJoinRequest(convoId: convoId, member: member))
                }
                public func createGroup(members: [String], name: String) async throws(Bluesky.Failure) -> Bluesky.API.Chat.Bsky.Group.Reply.CreateGroup {
                    try await self.contract.chat.bsky.group.createGroup(Bluesky.API.Chat.Bsky.Group.Request.CreateGroup(members: members, name: name))
                }
                public func createJoinLink(
                    convoId: String,
                    joinRule: Bluesky.API.Chat.Bsky.Group.Request.CreateJoinLink.JoinRule,
                    requireApproval: Bool? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Chat.Bsky.Group.Reply.CreateJoinLink {
                    try await self.contract.chat.bsky.group.createJoinLink(Bluesky.API.Chat.Bsky.Group.Request.CreateJoinLink(convoId: convoId, joinRule: joinRule, requireApproval: requireApproval))
                }
                public func disableJoinLink(convoId: String) async throws(Bluesky.Failure) -> Bluesky.API.Chat.Bsky.Group.Reply.DisableJoinLink {
                    try await self.contract.chat.bsky.group.disableJoinLink(Bluesky.API.Chat.Bsky.Group.Request.DisableJoinLink(convoId: convoId))
                }
                public func editGroup(convoId: String, name: String) async throws(Bluesky.Failure) -> Bluesky.API.Chat.Bsky.Group.Reply.EditGroup {
                    try await self.contract.chat.bsky.group.editGroup(Bluesky.API.Chat.Bsky.Group.Request.EditGroup(convoId: convoId, name: name))
                }
                public func editJoinLink(
                    convoId: String,
                    requireApproval: Bool? = nil,
                    joinRule: Bluesky.API.Chat.Bsky.Group.Request.EditJoinLink.JoinRule? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Chat.Bsky.Group.Reply.EditJoinLink {
                    try await self.contract.chat.bsky.group.editJoinLink(Bluesky.API.Chat.Bsky.Group.Request.EditJoinLink(convoId: convoId, requireApproval: requireApproval, joinRule: joinRule))
                }
                public func enableJoinLink(convoId: String) async throws(Bluesky.Failure) -> Bluesky.API.Chat.Bsky.Group.Reply.EnableJoinLink {
                    try await self.contract.chat.bsky.group.enableJoinLink(Bluesky.API.Chat.Bsky.Group.Request.EnableJoinLink(convoId: convoId))
                }
                public func getJoinLinkPreviews(codes: [String]) async throws(Bluesky.Failure) -> Bluesky.API.Chat.Bsky.Group.Reply.GetJoinLinkPreviews {
                    try await self.contract.chat.bsky.group.getJoinLinkPreviews(Bluesky.API.Chat.Bsky.Group.Request.GetJoinLinkPreviewsQuery(codes: codes))
                }
                public func listJoinRequests(convoId: String, limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.Chat.Bsky.Group.Reply.ListJoinRequests {
                    try await self.contract.chat.bsky.group.listJoinRequests(Bluesky.API.Chat.Bsky.Group.Request.ListJoinRequestsQuery(convoId: convoId, limit: limit, cursor: cursor))
                }
                public func listMutualGroups(subject: String, limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.Chat.Bsky.Group.Reply.ListMutualGroups {
                    try await self.contract.chat.bsky.group.listMutualGroups(Bluesky.API.Chat.Bsky.Group.Request.ListMutualGroupsQuery(subject: subject, limit: limit, cursor: cursor))
                }
                public func rejectJoinRequest(convoId: String, member: String) async throws(Bluesky.Failure) -> JSON {
                    try await self.contract.chat.bsky.group.rejectJoinRequest(Bluesky.API.Chat.Bsky.Group.Request.RejectJoinRequest(convoId: convoId, member: member))
                }
                public func removeMembers(convoId: String, members: [String]) async throws(Bluesky.Failure) -> Bluesky.API.Chat.Bsky.Group.Reply.RemoveMembers {
                    try await self.contract.chat.bsky.group.removeMembers(Bluesky.API.Chat.Bsky.Group.Request.RemoveMembers(convoId: convoId, members: members))
                }
                public func requestJoin(code: String) async throws(Bluesky.Failure) -> Bluesky.API.Chat.Bsky.Group.Reply.RequestJoin {
                    try await self.contract.chat.bsky.group.requestJoin(Bluesky.API.Chat.Bsky.Group.Request.RequestJoin(code: code))
                }
                public func updateJoinRequestsRead(convoId: String) async throws(Bluesky.Failure) -> JSON {
                    try await self.contract.chat.bsky.group.updateJoinRequestsRead(Bluesky.API.Chat.Bsky.Group.Request.UpdateJoinRequestsRead(convoId: convoId))
                }
                public func withdrawJoinRequest(convoId: String) async throws(Bluesky.Failure) -> JSON {
                    try await self.contract.chat.bsky.group.withdrawJoinRequest(Bluesky.API.Chat.Bsky.Group.Request.WithdrawJoinRequest(convoId: convoId))
                }
            }

            public struct Moderation: Sendable {
                let contract: Bluesky.API
                public func getActorMetadata(actor: String) async throws(Bluesky.Failure) -> Bluesky.API.Chat.Bsky.Moderation.Reply.GetActorMetadata {
                    try await self.contract.chat.bsky.moderation.getActorMetadata(Bluesky.API.Chat.Bsky.Moderation.Request.GetActorMetadataQuery(actor: actor))
                }
                public func getConvo(convoId: String) async throws(Bluesky.Failure) -> Bluesky.API.Chat.Bsky.Moderation.Reply.GetConvo {
                    try await self.contract.chat.bsky.moderation.getConvo(Bluesky.API.Chat.Bsky.Moderation.Request.GetConvoQuery(convoId: convoId))
                }
                public func getConvoMembers(convoId: String, limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.Chat.Bsky.Moderation.Reply.GetConvoMembers {
                    try await self.contract.chat.bsky.moderation.getConvoMembers(Bluesky.API.Chat.Bsky.Moderation.Request.GetConvoMembersQuery(convoId: convoId, limit: limit, cursor: cursor))
                }
                public func getConvos(convoIds: [String]) async throws(Bluesky.Failure) -> Bluesky.API.Chat.Bsky.Moderation.Reply.GetConvos {
                    try await self.contract.chat.bsky.moderation.getConvos(Bluesky.API.Chat.Bsky.Moderation.Request.GetConvosQuery(convoIds: convoIds))
                }
                public func getMessageContext(
                    messageId: String,
                    convoId: String? = nil,
                    before: Int64? = nil,
                    after: Int64? = nil,
                    maxInterleavedSystemMessages: Int64? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Chat.Bsky.Moderation.Reply.GetMessageContext {
                    try await self.contract.chat.bsky.moderation.getMessageContext(
                        Bluesky.API.Chat.Bsky.Moderation.Request.GetMessageContextQuery(
                            messageId: messageId,
                            convoId: convoId,
                            before: before,
                            after: after,
                            maxInterleavedSystemMessages: maxInterleavedSystemMessages
                        )
                    )
                }
                public func updateActorAccess(actor: String, allowAccess: Bool, ref: String? = nil) async throws(Bluesky.Failure) {
                    try await self.contract.chat.bsky.moderation.updateActorAccess(Bluesky.API.Chat.Bsky.Moderation.Request.UpdateActorAccess(actor: actor, allowAccess: allowAccess, ref: ref))
                }
            }

            public struct Notification: Sendable {
                let contract: Bluesky.API
                public func getPreferences() async throws(Bluesky.Failure) -> Bluesky.API.Chat.Bsky.Notification.Reply.GetPreferences {
                    try await self.contract.chat.bsky.notification.getPreferences()
                }
                public func putPreferences(
                    chat: Bluesky.ChatBskyNotificationDefsChatPreference? = nil,
                    chatRequest: Bluesky.ChatBskyNotificationDefsChatPreference? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Chat.Bsky.Notification.Reply.PutPreferences {
                    try await self.contract.chat.bsky.notification.putPreferences(Bluesky.API.Chat.Bsky.Notification.Request.PutPreferences(chat: chat, chatRequest: chatRequest))
                }
            }
        }
    }
}
