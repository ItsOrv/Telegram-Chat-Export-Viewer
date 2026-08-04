import 'package:equatable/equatable.dart';

enum MediaType {
  photo,
  video,
  voice,
  audio,
  videoMessage,
  sticker,
  animation,
  file,
  unknown,
}

class MediaAttachment extends Equatable {
  final MediaType type;
  final String? path;
  final String? thumbnail;
  final int? width;
  final int? height;
  final int? durationSeconds;
  final String? mimeType;
  final String? fileName;
  final int? fileSize;
  final String? title;
  final String? performer;
  final bool sticker;

  const MediaAttachment({
    required this.type,
    this.path,
    this.thumbnail,
    this.width,
    this.height,
    this.durationSeconds,
    this.mimeType,
    this.fileName,
    this.fileSize,
    this.title,
    this.performer,
    this.sticker = false,
  });

  static MediaType inferType({
    String? mimeType,
    String? mediaType,
    String? path,
    bool isSticker = false,
    bool isAnimation = false,
    bool isVideoMessage = false,
    bool isVoice = false,
  }) {
    if (isSticker) return MediaType.sticker;
    if (isAnimation) return MediaType.animation;
    if (isVideoMessage) return MediaType.videoMessage;
    if (isVoice) return MediaType.voice;

    final mt = mimeType?.toLowerCase() ?? '';
    if (mt.startsWith('image/')) {
      if (mt.contains('webp')) return MediaType.sticker;
      if (mt.contains('gif')) return MediaType.animation;
      return MediaType.photo;
    }
    if (mt.startsWith('video/')) return MediaType.video;
    if (mt.startsWith('audio/')) return MediaType.audio;

    if (mediaType != null) {
      switch (mediaType) {
        case 'sticker':
          return MediaType.sticker;
        case 'animation':
          return MediaType.animation;
        case 'video_message':
          return MediaType.videoMessage;
        case 'voice_message':
          return MediaType.voice;
