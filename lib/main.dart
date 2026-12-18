import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
import 'package:note_app_with_hive/l10n/app_localization.dart';
import 'package:note_app_with_hive/models/note.dart';
import 'package:note_app_with_hive/pages/home_page.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:note_app_with_hive/pages/theme/theme_provider.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  Hive.registerAdapter(NoteAdapter());
  Hive.registerAdapter(NoteAdapter());

  await Hive.openBox<Note>("notes");

  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    return MaterialApp(
      theme: themeProvider.themeData,
      locale: Locale("fa"),
      supportedLocales: [Locale("en"), Locale("fa"), Locale("ps")],
      localizationsDelegates: [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      // builder: (context, child) {
      //   final currentTheme = Theme.of(context);
      //   final locale = AppLocalizations.of(context)!.localeName;
      //   final isEnglish = locale == "en";

      //   // return Theme(
      //   //   // data: currentTheme.copyWith(
      //   //   //   textTheme: isEnglish
      //   //   //       ? GoogleFonts.interTextTheme(currentTheme.textTheme)
      //   //   //       : GoogleFonts.vazirmatnTextTheme(currentTheme.textTheme),
      //   //   // ),
      //   //   child: child!,
      //   // );
      // },
      // builder: (context, child) {
      //   final locale = AppLocalizations.of(context)!.localeName;

      //   final currentTheme = Theme.of(context);

      //   return Theme(
      //     data: currentTheme.copyWith(
      //       textTheme: currentTheme.textTheme.apply(
      //         fontFamily: locale == "en" ? "Inter" : "Vazirmatn",
      //       ),
      //     ),
      //     child: child!,
      //   );
      // },
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}
