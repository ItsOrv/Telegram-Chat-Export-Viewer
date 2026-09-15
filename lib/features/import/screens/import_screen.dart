import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/theme/telegram_colors.dart';
import '../bloc/import_bloc.dart';

class ImportScreen extends StatelessWidget {
  const ImportScreen({super.key, this.standalone = false});

  final bool standalone;

  Future<void> _pickFolder(BuildContext context) async {
    final picked = await FilePicker.platform.getDirectoryPath(
      dialogTitle: 'Select Telegram export folder',
    );
    if (picked == null) return;
    if (!context.mounted) return;
    context.read<ImportBloc>().add(ImportPathRequested(picked));
  }

  Future<void> _pickFile(BuildContext context) async {
    final result = await FilePicker.platform.pickFiles(
      dialogTitle: 'Select result.json',
      allowedExtensions: ['json'],
      type: FileType.custom,
    );
    final path = result?.files.single.path;
    if (path == null) return;
    if (!context.mounted) return;
    context.read<ImportBloc>().add(ImportPathRequested(path));
  }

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
