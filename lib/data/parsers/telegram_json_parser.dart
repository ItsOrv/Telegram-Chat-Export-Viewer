import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;

import '../models/chat.dart';
import '../models/contact_info.dart';
import '../models/media_attachment.dart';
import '../models/message.dart';
import '../models/text_entity.dart';

class TelegramJsonParser {
  TelegramJsonParser({required this.exportRoot});

  final String exportRoot;

  Future<ParsedExport> parseFile(String resultJsonPath) async {
    final root = exportRoot;
    return compute(_parseInIsolate,
        _ParseRequest(path: resultJsonPath, exportRoot: root));
  }

  static ParsedExport _parseInIsolate(_ParseRequest req) {
    final raw = File(req.path).readAsStringSync();
    final data = json.decode(raw) as Map<String, dynamic>;
    final parser = TelegramJsonParser(exportRoot: req.exportRoot);
    return parser.parseJson(data);
  }

  ParsedExport parseJson(Map<String, dynamic> root) {
    final chatId = _asInt(root['id']) ?? _asInt(root['chat_id']) ?? 0;
    final name = (root['name'] as String?) ?? 'Chat';
    final type = Chat.parseType(root['type'] as String? ?? 'unknown');

    final rawMessages = root['messages'] as List? ?? const [];
    final messages = <Message>[];
    for (final raw in rawMessages) {
      if (raw is Map<String, dynamic>) {
        messages.add(_parseMessage(raw));
      }
    }

    DateTime? last;
    String? preview;
    for (var i = messages.length - 1; i >= 0; i--) {
      final m = messages[i];
      if (m.isService) continue;
      last = m.date;
      preview = _previewFor(m);
      break;
    }

    final photoPath = _findChatPhoto(messages);

    final chat = Chat(
      id: chatId,
      name: name,
      type: type,
      exportRoot: exportRoot,
      messageCount: messages.length,
      lastMessageDate: last ?? (messages.isNotEmpty ? messages.last.date : null),
      lastMessagePreview: preview,
      photoPath: photoPath,
    );

    return ParsedExport(chat: chat, messages: messages);
  }

  String? _findChatPhoto(List<Message> messages) {
    final candidates = <Directory>[
      Directory(p.join(exportRoot, 'profile_pictures')),
      Directory(p.join(exportRoot, 'chat_photos')),
    ];
    for (final dir in candidates) {
      if (!dir.existsSync()) continue;
      final files = dir
          .listSync()
          .whereType<File>()
          .where((f) => _isImage(f.path))
          .toList()
        ..sort((a, b) => a.path.compareTo(b.path));
      if (files.isNotEmpty) return files.last.path;
    }
    for (var i = messages.length - 1; i >= 0; i--) {
      final m = messages[i];
      if (m.isService && m.action == ServiceAction.editChatPhoto) {
        final photo = m.media?.path;
        if (photo != null && File(photo).existsSync()) return photo;
      }
    }
    return null;
  }

  bool _isImage(String path) {
    final lower = path.toLowerCase();
    return lower.endsWith('.jpg') ||
        lower.endsWith('.jpeg') ||
        lower.endsWith('.png') ||
        lower.endsWith('.webp');
  }

  Message _parseMessage(Map<String, dynamic> j) {
    final kindStr = j['type'] as String? ?? 'message';
    final kind = kindStr == 'service' ? MessageKind.service : MessageKind.message;

    final id = _asInt(j['id']) ?? 0;
    final date = _parseDate(j['date_unixtime'], j['date']) ?? DateTime.now();
    final edited = _parseDate(j['edited_unixtime'], j['edited']);

    final fromName = (j['from'] as String?) ??
        (j['actor'] as String?) ??
        '';
    final fromId = _extractActorId(j['from_id'] ?? j['actor_id']);

    final entities = _parseEntities(j);
    final replyTo = _asInt(j['reply_to_message_id']);

    final forwardedFrom = j['forwarded_from'] as String?;
    final forwardedDate = _parseDate(null, j['forwarded_date'] as String?);

    final media = _parseMedia(j);
    final contact = _parseContact(j);
    final location = _parseLocation(j);
    final poll = _parsePoll(j);

    ServiceAction? action;
    List<String> actors = const [];
    String? actionTitle;
    if (kind == MessageKind.service) {
      action = _parseAction(j['action'] as String?);
      actionTitle = j['title'] as String? ?? j['game_title'] as String?;
      final members = j['members'] as List?;
      if (members != null) actors = members.cast<String>();
    }

    final viaBotId = _asInt(j['via_bot_id']);
    final viaBotName = j['via_bot'] as String?;

    return Message(
      id: id,
      kind: kind,
      date: date,
      editedDate: edited,
      fromName: fromName,
      fromId: fromId,
      entities: entities,
      replyToId: replyTo,
      forwardedFrom: forwardedFrom,
      forwardedDate: forwardedDate,
      media: media,
      contact: contact,
      location: location,
      poll: poll,
      action: action,
      actionActors: actors,
      actionTitle: actionTitle,
      viaBotId: viaBotId,
      viaBotName: viaBotName,
    );
  }

  List<TextEntity> _parseEntities(Map<String, dynamic> j) {
    final raw = j['text_entities'] as List?;
    if (raw != null) {
      return raw
          .whereType<Map<String, dynamic>>()
          .map(TextEntity.fromJson)
          .toList();
    }
    final text = j['text'];
    if (text is String) {
      if (text.isEmpty) return const [];
      return [TextEntity(type: EntityType.plain, text: text)];
    }
    if (text is List) {
      final result = <TextEntity>[];
      for (final part in text) {
        if (part is String) {
          if (part.isEmpty) continue;
          result.add(TextEntity(type: EntityType.plain, text: part));
        } else if (part is Map<String, dynamic>) {
          result.add(TextEntity.fromJson(part));
        }
      }
      return result;
    }
    return const [];
  }

  MediaAttachment? _parseMedia(Map<String, dynamic> j) {
    final photo = j['photo'] as String?;
    final file = j['file'] as String?;
    if (photo == null && file == null) return null;

    final mediaTypeRaw = j['media_type'] as String?;
    final mime = j['mime_type'] as String?;

    final isSticker = mediaTypeRaw == 'sticker';
    final isAnimation = mediaTypeRaw == 'animation';
    final isVideoMessage = mediaTypeRaw == 'video_message';
    final isVoice = mediaTypeRaw == 'voice_message';

    final inferred = MediaAttachment.inferType(
      mimeType: mime,
      mediaType: mediaTypeRaw,
      path: photo ?? file,
      isSticker: isSticker,
      isAnimation: isAnimation,
      isVideoMessage: isVideoMessage,
      isVoice: isVoice,
    );

    final type = photo != null && mediaTypeRaw == null && mime == null
        ? MediaType.photo
        : inferred;

    return MediaAttachment(
      type: type,
      path: _resolve(photo ?? file),
      thumbnail: _resolve(j['thumbnail'] as String?),
      width: _asInt(j['width']),
      height: _asInt(j['height']),
      durationSeconds: _asInt(j['duration_seconds']),
      mimeType: mime,
      fileName: j['file_name'] as String?,
      fileSize: _asInt(j['file_size']),
      title: j['title'] as String?,
      performer: j['performer'] as String?,
      sticker: isSticker || j['sticker_emoji'] != null,
    );
  }

  ContactInfo? _parseContact(Map<String, dynamic> j) {
    final info = j['contact_information'] as Map<String, dynamic>?;
    if (info == null) return null;
    return ContactInfo(
      firstName: (info['first_name'] as String?) ?? '',
      lastName: info['last_name'] as String?,
      phoneNumber: info['phone_number'] as String?,
      vcard: j['contact_vcard'] as String?,
    );
  }

  LocationInfo? _parseLocation(Map<String, dynamic> j) {
    final loc = j['location_information'] as Map<String, dynamic>?;
    if (loc == null) return null;
    final lat = _asDouble(loc['latitude']);
    final lon = _asDouble(loc['longitude']);
    if (lat == null || lon == null) return null;
    return LocationInfo(
      latitude: lat,
      longitude: lon,
      title: j['place_name'] as String?,
      address: j['address'] as String?,
      livePeriodSeconds: _asInt(j['live_location_period_seconds']),
    );
  }

  PollInfo? _parsePoll(Map<String, dynamic> j) {
    final poll = j['poll'] as Map<String, dynamic>?;
    if (poll == null) return null;
    final answers = <PollAnswer>[];
    for (final a in (poll['answers'] as List? ?? const [])) {
      if (a is! Map<String, dynamic>) continue;
      answers.add(PollAnswer(
        text: a['text'] as String? ?? '',
        voters: _asInt(a['voters']) ?? 0,
        chosen: a['chosen'] == true,
      ));
    }
    return PollInfo(
      question: poll['question'] as String? ?? '',
      answers: answers,
      totalVoters: _asInt(poll['total_voters']) ?? 0,
      closed: poll['closed'] == true,
    );
  }

  ServiceAction _parseAction(String? raw) {
    switch (raw) {
      case 'phone_call':
        return ServiceAction.phoneCall;
      case 'pin_message':
        return ServiceAction.pinMessage;
      case 'edit_chat_theme':
      case 'edit_group_title':
      case 'edit_chat_title':
        return ServiceAction.editChatTitle;
      case 'edit_group_photo':
      case 'edit_chat_photo':
        return ServiceAction.editChatPhoto;
      case 'delete_group_photo':
      case 'delete_chat_photo':
        return ServiceAction.deleteChatPhoto;
      case 'create_group':
        return ServiceAction.createGroup;
      case 'create_channel':
        return ServiceAction.createChannel;
      case 'invite_members':
        return ServiceAction.inviteMembers;
      case 'remove_members':
        return ServiceAction.removeMembers;
      case 'joined_telegram':
      case 'joined_by_link':
      case 'join_group_by_link':
        return ServiceAction.joinedByLink;
      case 'migrate_from_group':
        return ServiceAction.migrateFromGroup;
      case 'migrate_to_supergroup':
        return ServiceAction.migrateToSupergroup;
      case 'score_in_game':
        return ServiceAction.scoreInGame;
      case 'group_call':
        return ServiceAction.groupCallStarted;
      case 'group_call_scheduled':
        return ServiceAction.groupCallStarted;
      case 'topic_created':
        return ServiceAction.topicCreated;
      case 'topic_edited':
        return ServiceAction.topicEdited;
      case 'send_premium_gift':
        return ServiceAction.giftPremium;
      default:
        return ServiceAction.unknown;
    }
  }

  String? _resolve(String? relative) {
    if (relative == null || relative.isEmpty) return null;
    if (relative == '(File not included. Change data exporting settings to download.)') {
      return null;
    }
    if (p.isAbsolute(relative)) return relative;
    return p.normalize(p.join(exportRoot, relative));
  }

  int? _asInt(dynamic v) {
    if (v == null) return null;
    if (v is int) return v;
    if (v is String) return int.tryParse(v);
    if (v is double) return v.toInt();
    return null;
  }

  double? _asDouble(dynamic v) {
    if (v == null) return null;
    if (v is double) return v;
    if (v is int) return v.toDouble();
    if (v is String) return double.tryParse(v);
    return null;
  }

  DateTime? _parseDate(dynamic unix, dynamic iso) {
    if (unix is int) {
      return DateTime.fromMillisecondsSinceEpoch(unix * 1000);
    }
    if (unix is String) {
      final n = int.tryParse(unix);
      if (n != null) return DateTime.fromMillisecondsSinceEpoch(n * 1000);
    }
    if (iso is String && iso.isNotEmpty) {
      try {
        return DateTime.parse(iso);
      } catch (_) {
        return null;
      }
    }
    return null;
  }

  int? _extractActorId(dynamic raw) {
    if (raw == null) return null;
    if (raw is int) return raw;
    if (raw is String) {
      final cleaned = raw.replaceAll(RegExp(r'[^0-9\-]'), '');
      return int.tryParse(cleaned);
    }
    return null;
  }

  String _previewFor(Message m) {
    if (m.media != null) {
      switch (m.media!.type) {
        case MediaType.photo:
          return m.plainText.isNotEmpty ? m.plainText : 'Photo';
        case MediaType.video:
          return m.plainText.isNotEmpty ? m.plainText : 'Video';
        case MediaType.voice:
          return 'Voice message';
        case MediaType.audio:
          return m.media!.title ?? 'Audio';
        case MediaType.videoMessage:
          return 'Video message';
        case MediaType.sticker:
          return 'Sticker';
        case MediaType.animation:
          return m.plainText.isNotEmpty ? m.plainText : 'GIF';
        case MediaType.file:
          return m.media!.fileName ?? 'File';
        case MediaType.unknown:
          return m.plainText;
      }
    }
    if (m.contact != null) return 'Contact: ${m.contact!.fullName}';
    if (m.location != null) return 'Location';
    if (m.poll != null) return 'Poll: ${m.poll!.question}';
    return m.plainText;
  }
}

class _ParseRequest {
  final String path;
  final String exportRoot;
  const _ParseRequest({required this.path, required this.exportRoot});
}
