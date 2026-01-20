import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:homework3/login_page.dart';
import 'home.dart';
import 'login_page.dart';

void main()async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());

}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      translations: Messages(),
      locale: const Locale('ar'),
      fallbackLocale: const Locale('en'),
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: ThemeMode.system,
      home: const Home(),
    );
  }
}

class Messages extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
    'en': {
      'title': 'Gmail',
      'theme': 'Change Theme',
      'lang': 'Arabic Language',
      'login_btn': 'Login',
      'primary': 'Primary',
      'promos': 'Promotions',
      'social': 'Social',
      'updates': 'Updates',
      'starred': 'Starred',
      'snoozed': 'Snoozed',
      'scheduled': 'Scheduled',
      'important': 'Important',
      'sent': 'Sent',
      'spam': 'Spam',
      'trash': 'Trash',
      'settings': 'Settings',
      'meet': 'Meet',
      'mail': 'Mail',
    },
    'ar': {
      'title': 'جيميل',
      'theme': 'تغيير المظهر',
      'lang': 'اللغة الإنجليزية',
      'login_btn': 'تسجيل الدخول',
      'primary': 'أساسي',
      'promos': 'العروض الترويجية',
      'social': 'الاجتماعية',
      'updates': 'التحديثات',
      'starred': 'المميزة بنجمة',
      'snoozed': 'المؤجلة',
      'scheduled': 'مجدول',
      'important': 'المهمة',
      'sent': 'البريد المرسل',
      'spam': 'رسائل غير مرغوب فيها',
      'trash': 'المهملات',
      'settings': 'الإعدادات',
      'meet': 'اجتماع',
      'mail': 'البريد',
    },
  };
}
