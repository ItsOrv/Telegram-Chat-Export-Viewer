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
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              openAppSettings();
            },
            child: const Text('OPEN SETTINGS'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: standalone ? AppBar(title: const Text('Import Chat')) : null,
      body: BlocConsumer<ImportBloc, ImportState>(
        listener: (context, state) {
          if (state.chatsImported > 0 && !state.inProgress) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  state.chatsImported == 1
                      ? 'Imported 1 chat'
                      : 'Imported ${state.chatsImported} chats',
                ),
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
            return _progress(context, state.statusText ?? 'Importing...');
          }
          return _empty(context);
        },
      ),
    );
  }

  Widget _progress(BuildContext context, String text) {
    final brightness = Theme.of(context).brightness;
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(
              strokeWidth: 2.5,
              color: TelegramColors.accentOf(brightness),
            ),
            const SizedBox(height: 20),
            Text(
              text,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: TelegramColors.textSecondaryOf(brightness),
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
