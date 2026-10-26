import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../core/theme/telegram_colors.dart';
import '../bloc/import_bloc.dart';

class ImportScreen extends StatelessWidget {
  const ImportScreen({super.key, this.standalone = false});

  final bool standalone;

  Future<bool> _ensurePermission(BuildContext context) async {
    if (!Theme.of(context).platform.toString().contains('android')) return true;
    var status = await Permission.manageExternalStorage.status;
    if (status.isGranted) return true;
    status = await Permission.manageExternalStorage.request();
    if (status.isGranted) return true;
    var legacy = await Permission.storage.status;
    if (legacy.isGranted) return true;
    legacy = await Permission.storage.request();
    return legacy.isGranted;
  }

  Future<void> _pickFolder(BuildContext context) async {
    final ok = await _ensurePermission(context);
    if (!context.mounted) return;
    if (!ok) {
      _showPermissionDialog(context);
      return;
    }
    final picked = await FilePicker.platform.getDirectoryPath(
      dialogTitle: 'Select Telegram export folder',
    );
    if (picked == null) return;
    if (!context.mounted) return;
    context.read<ImportBloc>().add(ImportPathRequested(picked));
  }

  Future<void> _pickJson(BuildContext context) async {
    final ok = await _ensurePermission(context);
    if (!context.mounted) return;
    if (!ok) {
      _showPermissionDialog(context);
      return;
    }
    final result = await FilePicker.platform.pickFiles(
      dialogTitle: 'Select result.json',
      allowedExtensions: const ['json'],
      type: FileType.custom,
    );
    final path = result?.files.single.path;
    if (path == null) return;
    if (!context.mounted) return;
    context.read<ImportBloc>().add(ImportPathRequested(path));
  }

  Future<void> _pickHtml(BuildContext context) async {
    final ok = await _ensurePermission(context);
    if (!context.mounted) return;
    if (!ok) {
      _showPermissionDialog(context);
      return;
    }
    final result = await FilePicker.platform.pickFiles(
      dialogTitle: 'Select any messages.html',
      allowedExtensions: const ['html'],
      type: FileType.custom,
    );
    final path = result?.files.single.path;
    if (path == null) return;
    if (!context.mounted) return;
    context.read<ImportBloc>().add(ImportPathRequested(path));
  }

  Future<void> _pickZip(BuildContext context) async {
    final ok = await _ensurePermission(context);
    if (!context.mounted) return;
    if (!ok) {
      _showPermissionDialog(context);
      return;
    }
    final result = await FilePicker.platform.pickFiles(
      dialogTitle: 'Select zipped export',
      allowedExtensions: const ['zip'],
      type: FileType.custom,
    );
    final path = result?.files.single.path;
    if (path == null) return;
    if (!context.mounted) return;
    context.read<ImportBloc>().add(ImportZipRequested(path));
  }

  void _showPermissionDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        title: const Text('Storage access needed'),
        content: const Text(
          'TE Reader needs storage access to read your exported Telegram chats.\n\n'
          'Open Settings and enable "All files access" for TE Reader.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('NOT NOW'),
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: standalone
          ? AppBar(title: const Text('Import Chat'))
          : null,
      body: BlocConsumer<ImportBloc, ImportState>(
        listener: (context, state) {
          if (state.chatsImported > 0 && !state.inProgress) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Imported ${state.chatsImported} chat(s)'),
              ),
            );
            if (standalone) Navigator.of(context).maybePop();
          }
          if (state.error != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.error!)),
            );
          }
        },
        builder: (context, state) {
          if (state.inProgress) {
            return _progress(state.statusText ?? 'Importing...');
          }
          return _empty(context);
        },
      ),
    );
  }

  Widget _progress(String text) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CircularProgressIndicator(
            color: TelegramColors.appBar,
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Text(
              text,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14, color: TelegramColors.textSecondary),
            ),
          )
        ],
      ),
    );
  }

  Widget _empty(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 96,
              height: 96,
              decoration: const BoxDecoration(
                color: TelegramColors.appBar,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.cloud_upload_outlined, color: Colors.white, size: 48),
            ),
            const SizedBox(height: 24),
            const Text(
              'Import Telegram export',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            const Text(
              'Pick the folder you exported from Telegram Desktop, or select result.json directly.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: TelegramColors.textSecondary),
            ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              onPressed: () => _pickFolder(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: TelegramColors.appBar,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              ),
              icon: const Icon(Icons.folder_open),
              label: const Text('Pick folder'),
            ),
            const SizedBox(height: 12),
            TextButton.icon(
              onPressed: () => _pickFile(context),
              icon: const Icon(Icons.description_outlined),
              label: const Text('Pick result.json'),
            ),
          ],
        ),
      ),
    );
  }
}
