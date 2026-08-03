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
