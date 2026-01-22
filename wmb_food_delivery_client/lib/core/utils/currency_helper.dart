import 'package:flutter/material.dart';

String getCurrency(BuildContext context) {
  final locale = Localizations.localeOf(context);
  if (locale.languageCode == 'ar') {
    return 'ل.س';
  }
  return 'S.P';
}
