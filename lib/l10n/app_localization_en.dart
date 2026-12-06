// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localization.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get homePage => 'Hi wellcom To home';

  @override
  String get createNoteAppbar => 'Create New Note';

  @override
  String get createNoteTitle => 'Title';

  @override
  String get createNoteContent => 'Content';

  @override
  String get createNoteSave => 'Save';
}
