import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:notes_app/features/home%20screen/home-screen.dart';
import 'package:notes_app/features/editor%20screen/note-provider.dart';
import 'package:provider/provider.dart';
import 'package:hive/hive.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  await Hive.openBox('notesBox');
  runApp(
    DevicePreview(
      builder: (context) => ChangeNotifierProvider(
        create: (context) => NotesProvider(),
        child: const MyApp(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          builder: DevicePreview.appBuilder,
          locale: DevicePreview.locale(context),
          localizationsDelegates: const [FlutterQuillLocalizations.delegate],
          supportedLocales: const [Locale('en')],
          title: 'Flutter Demo',
          theme: ThemeData(textTheme: GoogleFonts.nunitoTextTheme()),
          home: HomeScreen(),
        );
      },
    );
  }
}
