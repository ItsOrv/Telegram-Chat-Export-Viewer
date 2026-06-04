import 'dart:io';

import 'package:html/dom.dart' as dom;
import 'package:html/parser.dart' as html_parser;
import 'package:path/path.dart' as p;

import '../models/chat.dart';
import '../models/contact_info.dart';
import '../models/media_attachment.dart';
import '../models/message.dart';
import '../models/text_entity.dart';

class TelegramHtmlParser {
  TelegramHtmlParser({required this.exportRoot});

  final String exportRoot;

  Future<ParsedExport> parseFolder() async {
    final files = await _listMessageFiles(exportRoot);
    files.sort((a, b) => a.path.compareTo(b.path));

    String? chatName;
    ChatType chatType = ChatType.unknown;
    int? chatId;
    final messages = <Message>[];
    Message? lastReal;

    for (final f in files) {
      final doc = html_parser.parse(await f.readAsString());
      chatName ??= _extractChatName(doc);
      chatType = chatType == ChatType.unknown ? _extractChatType(doc) : chatType;
      chatId ??= _extractChatId(doc);

      Message? prev;
      for (final el in doc.querySelectorAll('.message')) {
        final m = _parseMessage(el, prev);
        if (m == null) continue;
        messages.add(m);
        if (!m.isService) {
          lastReal = m;
          prev = m;
        }
      }
    }

    final preview = lastReal == null ? null : _preview(lastReal);

    return ParsedExport(
      chat: Chat(
        id: chatId ?? exportRoot.hashCode,
        name: chatName ?? 'Imported chat',
        type: chatType,
        exportRoot: exportRoot,
        messageCount: messages.length,
        lastMessageDate: lastReal?.date,
        lastMessagePreview: preview,
      ),
      messages: messages,
    );
  }

  Future<List<File>> _listMessageFiles(String root) async {
    final dir = Directory(root);
    if (!dir.existsSync()) return const [];
    final result = <File>[];
    await for (final ent in dir.list(followLinks: false)) {
      if (ent is File) {
        final name = p.basename(ent.path);
        if (name.startsWith('messages') && name.endsWith('.html')) {
          result.add(ent);
        }
      }
    }
    return result;
  }

  String? _extractChatName(dom.Document doc) {
    final el = doc.querySelector('.page_header .text.bold') ??
        doc.querySelector('.text.bold');
    return el?.text.trim();
  }

  ChatType _extractChatType(dom.Document doc) {
    final body = doc.body?.text.toLowerCase() ?? '';
    if (body.contains('channel')) return ChatType.privateChannel;
    if (body.contains('supergroup')) return ChatType.privateSupergroup;
    if (body.contains('group')) return ChatType.privateGroup;
    return ChatType.personal;
  }

  int? _extractChatId(dom.Document doc) {
    final attr = doc.querySelector('[data-peer-id]')?.attributes['data-peer-id'];
    return attr == null ? null : int.tryParse(attr);
  }

  Message? _parseMessage(dom.Element el, Message? prev) {
    final id = int.tryParse(el.id.replaceFirst('message', '')) ?? 0;
    final isService = el.classes.contains('service');

    final dateEl = el.querySelector('.date');
    final date = _parseDate(dateEl) ?? DateTime.fromMillisecondsSinceEpoch(0);

    final fromName = el.querySelector('.from_name')?.text.trim() ??
        (el.classes.contains('joined') && prev != null ? prev.fromName : '');

    final replyId = _extractReplyId(el);
    final forwarded = el.querySelector('.forwarded .from_name')?.text.trim();

    final body = el.querySelector('.body');
    final entities = body == null ? <TextEntity>[] : _parseBodyText(body);

    final media = _parseMedia(el);
    final contact = _parseContact(el);
    final location = _parseLocation(el);
    final poll = _parsePoll(el);
    ServiceAction? action;
    if (isService) {
      action = _serviceAction(el.text);
    }

    return Message(
      id: id,
      kind: isService ? MessageKind.service : MessageKind.message,
      date: date,
      fromName: fromName,
      entities: entities,
      replyToId: replyId,
      forwardedFrom: forwarded,
      media: media,
      contact: contact,
      location: location,
      poll: poll,
      action: action,
    );
  }

  List<TextEntity> _parseBodyText(dom.Element body) {
    final text = body.querySelector('.text');
    if (text == null) return const [];
    final entities = <TextEntity>[];
    _walk(text, entities, EntityType.plain);
    return entities;
  }

  void _walk(dom.Node node, List<TextEntity> entities, EntityType inherit) {
    for (final child in node.nodes) {
      if (child is dom.Text) {
        final t = child.text;
        if (t.isEmpty) continue;
        entities.add(TextEntity(type: inherit, text: t));
      } else if (child is dom.Element) {
        final type = _mapTag(child, inherit);
        if (child.localName == 'a') {
          final href = child.attributes['href'];
          entities.add(TextEntity(
            type: EntityType.textLink,
            text: child.text,
            href: href,
          ));
        } else if (child.localName == 'br') {
          entities.add(const TextEntity(type: EntityType.plain, text: '\n'));
        } else {
          _walk(child, entities, type);
        }
      }
    }
  }

  EntityType _mapTag(dom.Element el, EntityType inherit) {
    switch (el.localName) {
      case 'b':
      case 'strong':
        return EntityType.bold;
      case 'i':
      case 'em':
        return EntityType.italic;
      case 'u':
        return EntityType.underline;
      case 's':
      case 'del':
        return EntityType.strikethrough;
      case 'code':
        return EntityType.code;
      case 'pre':
        return EntityType.pre;
      case 'blockquote':
        return EntityType.blockquote;
      default:
        return inherit;
    }
  }

  int? _extractReplyId(dom.Element el) {
    final reply = el.querySelector('.reply_to a');
    final href = reply?.attributes['href'];
    if (href == null) return null;
    final m = RegExp(r'message(\d+)').firstMatch(href);
    return m == null ? null : int.tryParse(m.group(1)!);
  }

  MediaAttachment? _parseMedia(dom.Element el) {
    final media = el.querySelector('.media_wrap');
    if (media == null) return null;

    final photo = media.querySelector('.photo_wrap');
    if (photo != null) {
      final img = photo.querySelector('img');
      final href = photo.attributes['href'] ?? img?.attributes['src'];
      return MediaAttachment(
        type: MediaType.photo,
        path: _resolve(href),
        thumbnail: _resolve(img?.attributes['src']),
      );
    }

    final video = media.querySelector('.video_file_wrap');
    if (video != null) {
      final href = video.attributes['href'];
      final thumb = video.querySelector('img')?.attributes['src'];
      return MediaAttachment(
        type: MediaType.video,
        path: _resolve(href),
        thumbnail: _resolve(thumb),
      );
    }

    final voice = media.querySelector('.voice_message_wrap');
    if (voice != null) {
      return MediaAttachment(
        type: MediaType.voice,
        path: _resolve(voice.attributes['href']),
      );
    }

    final sticker = media.querySelector('.sticker_wrap');
    if (sticker != null) {
      final img = sticker.querySelector('img');
      return MediaAttachment(
        type: MediaType.sticker,
        path: _resolve(img?.attributes['src']),
        sticker: true,
      );
    }

    final anim = media.querySelector('.animated_wrap');
    if (anim != null) {
      return MediaAttachment(
        type: MediaType.animation,
        path: _resolve(anim.attributes['href']),
      );
    }

    final file = media.querySelector('.media_file');
    if (file != null) {
      final href = file.attributes['href'] ??
          file.querySelector('a')?.attributes['href'];
      final title = file.querySelector('.title')?.text.trim();
      return MediaAttachment(
        type: MediaType.file,
        path: _resolve(href),
        fileName: title,
      );
    }

    return null;
  }

  ContactInfo? _parseContact(dom.Element el) {
    final c = el.querySelector('.contact_wrap');
    if (c == null) return null;
    final name = c.querySelector('.title')?.text.trim() ?? '';
    final phone = c.querySelector('.details')?.text.trim();
    final parts = name.split(' ');
    return ContactInfo(
      firstName: parts.first,
      lastName: parts.length > 1 ? parts.sublist(1).join(' ') : null,
      phoneNumber: phone,
    );
  }

  LocationInfo? _parseLocation(dom.Element el) {
    final loc = el.querySelector('.media_geo');
    if (loc == null) return null;
    final href = loc.querySelector('a')?.attributes['href'] ?? '';
    final m = RegExp(r'q=(-?[\d.]+),(-?[\d.]+)').firstMatch(href);
    if (m == null) return null;
    return LocationInfo(
      latitude: double.parse(m.group(1)!),
      longitude: double.parse(m.group(2)!),
      title: loc.querySelector('.title')?.text.trim(),
    );
  }

  PollInfo? _parsePoll(dom.Element el) {
    final poll = el.querySelector('.media_poll');
    if (poll == null) return null;
    final question = poll.querySelector('.question')?.text.trim() ?? '';
    final answers = <PollAnswer>[];
    for (final a in poll.querySelectorAll('.answer')) {
      answers.add(PollAnswer(
        text: a.querySelector('.text')?.text.trim() ?? '',
        voters: int.tryParse(a.querySelector('.percent')?.text.replaceAll('%', '').trim() ?? '0') ?? 0,
      ));
    }
    return PollInfo(question: question, answers: answers, totalVoters: 0);
  }

  ServiceAction _serviceAction(String text) {
    final t = text.toLowerCase();
    if (t.contains('pinned')) return ServiceAction.pinMessage;
    if (t.contains('joined')) return ServiceAction.joinedByLink;
    if (t.contains('added')) return ServiceAction.inviteMembers;
    if (t.contains('removed')) return ServiceAction.removeMembers;
    if (t.contains('group photo')) return ServiceAction.editChatPhoto;
    if (t.contains('group title') || t.contains('chat title')) {
      return ServiceAction.editChatTitle;
    }
    return ServiceAction.unknown;
  }

  DateTime? _parseDate(dom.Element? dateEl) {
    if (dateEl == null) return null;
    final title = dateEl.attributes['title'];
    if (title != null) {
      try {
        return _parseLocalDate(title);
      } catch (_) {}
    }
    return null;
  }

  DateTime _parseLocalDate(String s) {
    final m = RegExp(r'(\d{2})\.(\d{2})\.(\d{4})\s+(\d{2}):(\d{2}):(\d{2})').firstMatch(s);
    if (m == null) throw FormatException('bad date: $s');
    return DateTime(
      int.parse(m.group(3)!),
      int.parse(m.group(2)!),
      int.parse(m.group(1)!),
      int.parse(m.group(4)!),
      int.parse(m.group(5)!),
      int.parse(m.group(6)!),
    );
  }

  String? _resolve(String? rel) {
    if (rel == null || rel.isEmpty) return null;
    if (rel.startsWith('http')) return null;
    if (p.isAbsolute(rel)) return rel;
    return p.normalize(p.join(exportRoot, rel));
  }

  String _preview(Message m) {
    if (m.media != null) {
      switch (m.media!.type) {
        case MediaType.photo:
          return m.plainText.isNotEmpty ? m.plainText : 'Photo';
        case MediaType.video:
          return 'Video';
        case MediaType.voice:
          return 'Voice message';
        case MediaType.sticker:
          return 'Sticker';
        case MediaType.animation:
          return 'GIF';
        case MediaType.file:
          return m.media!.fileName ?? 'File';
        default:
          return m.plainText;
      }
    }
    return m.plainText;
  }
}
