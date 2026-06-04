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
            ),
          ],
        ),
      ),
    );
  }

  Widget _empty(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final accent = TelegramColors.accentOf(brightness);
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 8),
          Center(
            child: Container(
              width: 92,
              height: 92,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [accent.withValues(alpha: 0.18), accent.withValues(alpha: 0.06)],
                ),
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Icon(Icons.cloud_upload_outlined, color: accent, size: 44),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'Import Telegram export',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: TelegramColors.textPrimaryOf(brightness),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Choose a folder, a result.json, a messages.html, or a zipped export.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13.5,
              color: TelegramColors.textSecondaryOf(brightness),
              height: 1.4,
            ),
          ),
          const SizedBox(height: 22),
          _option(
            context,
            icon: Icons.folder_open_rounded,
            title: 'Pick export folder',
            subtitle: 'Recommended for full media support',
            onTap: () => _pickFolder(context),
          ),
          _option(
            context,
            icon: Icons.description_outlined,
            title: 'Pick result.json',
            subtitle: 'Telegram Desktop JSON export',
            onTap: () => _pickJson(context),
          ),
          _option(
            context,
            icon: Icons.html_rounded,
            title: 'Pick messages.html',
            subtitle: 'Telegram Desktop HTML export',
            onTap: () => _pickHtml(context),
          ),
          _option(
            context,
            icon: Icons.folder_zip_outlined,
            title: 'Pick zipped export',
            subtitle: 'Works on all Android versions',
            onTap: () => _pickZip(context),
          ),
        ],
      ),
    );
  }

  Widget _option(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    final brightness = Theme.of(context).brightness;
    final accent = TelegramColors.accentOf(brightness);
    final divider = TelegramColors.dividerOf(brightness);
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              border: Border.all(color: divider),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: 0.12),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: accent, size: 22),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: TelegramColors.textPrimaryOf(brightness),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 12.5,
                          color: TelegramColors.textSecondaryOf(brightness),
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.chevron_right_rounded,
                  color: TelegramColors.textSecondaryOf(brightness),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
