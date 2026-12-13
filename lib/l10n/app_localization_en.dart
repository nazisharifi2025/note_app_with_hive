// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localization.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get homePageappBar => 'Hi, wellcom to Home Page';

  @override
  String get homePageTitle => 'All Notes';

  @override
  String get homePageDescription => 'Notes based on their priority';

  @override
  String get drowerHeader => 'Notes';

  @override
  String get drowerHome => 'Home page';

  @override
  String get drowerCreate => 'Create Note';

  @override
  String get drowerManage => 'Mange Note';

  @override
  String get drowerTheme => 'Theme';

  @override
  String get drowerLanguage => 'Language';

  @override
  String get createNoteAppbar => 'Create New Note';

  @override
  String get createNoteTitle => 'Title';

  @override
  String get createNoteContent => 'Content';

  @override
  String get createNoteSave => 'Save';
}
