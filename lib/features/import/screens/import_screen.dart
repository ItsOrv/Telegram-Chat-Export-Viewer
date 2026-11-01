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
    if (Theme.of(context).platform != TargetPlatform.android) return true;
    var status = await Permission.manageExternalStorage.status;
    if (status.isGranted) return true;
    status = await Permission.manageExternalStorage.request();
    if (status.isGranted) return true;
    var legacy = await Permission.storage.status;
    if (legacy.isGranted) return true;
    legacy = await Permission.storage.request();
    return legacy.isGranted;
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
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [accent.withValues(alpha: 0.18), accent.withValues(alpha: 0.06)],
                ),
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Icon(Icons.cloud_upload_outlined, color: accent, size: 38),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            'Import Telegram export',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w600,
              color: TelegramColors.textPrimaryOf(brightness),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Choose how you want to import.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13.5,
              color: TelegramColors.textSecondaryOf(brightness),
            ),
          ),
          const SizedBox(height: 18),
          _option(
            context,
            icon: Icons.folder_zip_outlined,
            title: 'Pick zipped export',
            subtitle: 'Recommended  ·  Full media support',
            highlighted: true,
            onTap: () => _pickZip(context),
          ),
          _hint(context,
              'Zip your entire export folder on the desktop, copy the .zip to your phone, then pick it here. Photos, videos, voice, and stickers will all be displayed.'),
          const SizedBox(height: 6),
          _option(
            context,
            icon: Icons.folder_open_rounded,
            title: 'Pick export folder',
            subtitle: 'Needs "All files access" granted',
            onTap: () => _pickFolder(context),
          ),
          _option(
            context,
            icon: Icons.description_outlined,
            title: 'Pick result.json only',
            subtitle: 'Text and links only · no media',
            onTap: () => _pickJson(context),
          ),
          _option(
            context,
            icon: Icons.html_rounded,
            title: 'Pick messages.html',
            subtitle: 'For HTML-format exports',
            onTap: () => _pickHtml(context),
          ),
        ],
      ),
    );
  }

  Widget _hint(BuildContext context, String text) {
    final brightness = Theme.of(context).brightness;
    final accent = TelegramColors.accentOf(brightness);
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 6, 8, 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info_outline_rounded, size: 14, color: accent),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 12,
                color: TelegramColors.textSecondaryOf(brightness),
                height: 1.4,
              ),
            ),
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
    bool highlighted = false,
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
              color: highlighted ? accent.withValues(alpha: 0.06) : null,
              border: Border.all(
                color: highlighted ? accent : divider,
                width: highlighted ? 1.4 : 1,
              ),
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
                          color: highlighted
                              ? accent
                              : TelegramColors.textSecondaryOf(brightness),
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
