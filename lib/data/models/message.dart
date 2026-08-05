import 'package:equatable/equatable.dart';

import 'contact_info.dart';
import 'media_attachment.dart';
import 'text_entity.dart';

enum MessageKind { message, service }

enum ServiceAction {
  unknown,
  phoneCall,
  pinMessage,
  editChatTitle,
  editChatPhoto,
  deleteChatPhoto,
  createGroup,
  createChannel,
  inviteMembers,
  removeMembers,
  joinedByLink,
  migrateFromGroup,
  migrateToSupergroup,
  scoreInGame,
  groupCallStarted,
  groupCallEnded,
  topicCreated,
  topicEdited,
  giftPremium,
}

class Message extends Equatable {
  final int id;
  final MessageKind kind;
  final DateTime date;
  final DateTime? editedDate;
  final String fromName;
  final int? fromId;
  final List<TextEntity> entities;
  final int? replyToId;
  final String? forwardedFrom;
  final DateTime? forwardedDate;
  final MediaAttachment? media;
  final ContactInfo? contact;
  final LocationInfo? location;
  final PollInfo? poll;
  final ServiceAction? action;
  final List<String> actionActors;
  final String? actionTitle;
  final int? viaBotId;
  final String? viaBotName;
  final bool pinned;

  const Message({
    required this.id,
    required this.kind,
