import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:photo_view/photo_view.dart';
import 'package:photo_view/photo_view_gallery.dart';

import '../../../data/repositories/chat_repository.dart';

class PhotoViewerScreen extends StatefulWidget {
  const PhotoViewerScreen({
    super.key,
    required this.path,
    this.chatId,
    this.repo,
  });

  final String path;
  final int? chatId;
  final ChatRepository? repo;

  @override
  State<PhotoViewerScreen> createState() => _PhotoViewerScreenState();
}

class _PhotoViewerScreenState extends State<PhotoViewerScreen> {
  late List<String> _paths;
  late int _index;
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _paths = [widget.path];
    _index = 0;
    _pageController = PageController();
    if (widget.repo != null && widget.chatId != null) {
      _loadGallery();
    }
  }

  Future<void> _loadGallery() async {
    final all = await widget.repo!.photoPathsInChat(widget.chatId!);
    if (!mounted || all.isEmpty) return;
    final i = all.indexOf(widget.path);
    setState(() {
      _paths = all;
      _index = i < 0 ? 0 : i;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _pageController.jumpToPage(_index);
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.black54,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.white),
          onPressed: () => context.pop(),
        ),
        title: _paths.length > 1
            ? Text('${_index + 1} of ${_paths.length}',
                style: const TextStyle(color: Colors.white, fontSize: 15))
            : null,
        systemOverlayStyle: SystemUiOverlayStyle.light,
      ),
      body: PhotoViewGallery.builder(
        scrollPhysics: const BouncingScrollPhysics(),
        backgroundDecoration: const BoxDecoration(color: Colors.black),
        pageController: _pageController,
        onPageChanged: (i) => setState(() => _index = i),
        itemCount: _paths.length,
        builder: (context, index) {
          final path = _paths[index];
          return PhotoViewGalleryPageOptions(
            imageProvider: FileImage(File(path)),
            minScale: PhotoViewComputedScale.contained,
            maxScale: PhotoViewComputedScale.covered * 4,
            heroAttributes: PhotoViewHeroAttributes(tag: path),
          );
        },
        loadingBuilder: (context, event) => const Center(
          child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
        ),
      ),
    );
  }
}

