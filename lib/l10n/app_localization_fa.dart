// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localization.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class AppLocalizationsFa extends AppLocalizations {
  AppLocalizationsFa([String locale = 'fa']) : super(locale);

  @override
  String get homePageappBar => 'سلام به خانه خوش آمدید';

  @override
  String get homePageTitle => 'نوت ها';

  @override
  String get homePageDescription => 'نوت ها بر اساس اولویت بندی';

  @override
  String get drowerHeader => 'یادداشت‌ها';

  @override
  String get drowerHome => 'صفحه اصلی';

  @override
  String get drowerCreate => 'ایجاد یادداشت';

  @override
  String get drowerManage => 'مدیریت یادداشت‌ها';

  @override
  String get drowerTheme => 'قالب';

  @override
  String get drowerLanguage => 'زبان';

  @override
  String get createNoteAppbar => 'یاد داشت جدید';

  @override
  String get createNoteTitle => 'عنوان';

  @override
  String get createNoteContent => 'محتوا';

  @override
  String get createNoteSave => 'ذخیره';
}
