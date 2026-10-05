import 'package:flutter/material.dart';

import '../../../core/theme/telegram_colors.dart';
import '../../../core/theme/telegram_text_styles.dart';
import '../../../data/models/message.dart';

class ServiceMessageWidget extends StatelessWidget {
  const ServiceMessageWidget({super.key, required this.message});

  final Message message;

  String _label() {
    final from = message.fromName;
    switch (message.action) {
      case ServiceAction.pinMessage:
