import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart'; // إضافة مكتبة فيربايس
import 'database_helper.dart';
import 'home.dart'; // تأكد من استيراد صفحة الهوم للانتقال إليها

class LoginController extends GetxController {
  final dbHelper = DatabaseHelper();

  final nameC = TextEditingController();
  final emailC = TextEditingController();
  final passC = TextEditingController();

  var usersList = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadUsers();
  }

  void loadUsers() async {
    usersList.value = await dbHelper.getUsers();
  }

  void handleSave() async {
    // 1. فحص الحقول الفارغة
    if (nameC.text.isEmpty || emailC.text.isEmpty || passC.text.isEmpty) {
      Get.snackbar("خطأ", "أحد الحقول فارغة",
          backgroundColor: Colors.blue,
          snackPosition: SnackPosition.BOTTOM);
      return;
    }

    try {
      // 2. الحفظ في Firebase Cloud Firestore (المطلب رقم 5 و 6)
      await FirebaseFirestore.instance.collection('users').add({
        'name': nameC.text,
        'email': emailC.text,
        'password': passC.text,
        'timestamp': FieldValue.serverTimestamp(),
      });

      // 3. الحفظ المحلي في Sqflite (كودك الأصلي)
      Map<String, dynamic> userMap = {
        'name': nameC.text,
        'email': emailC.text,
        'password': passC.text,
      };
      await dbHelper.insertUser(userMap);

      // 4. تنظيف الحقول وتحديث القائمة
      nameC.clear();
      emailC.clear();
      passC.clear();
      loadUsers();

      Get.snackbar("نجاح", "تم حفظ البيانات في Firebase والهاتف",
          backgroundColor: Colors.green[200]);

      // 5. الانتقال لصفحة الهوم بعد النجاح
      Get.to(() => const Home());

    } catch (e) {
      Get.snackbar("خطأ في Firebase", e.toString(),
          backgroundColor: Colors.red[200]);
    }
  }
}

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    // تم الحفاظ على الألوان والتنسيق الخاص بك
    final Color c = Colors.white30;
    final controller = Get.put(LoginController());

    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                decoration: const BoxDecoration(color: Colors.blue),
                margin: const EdgeInsets.all(30),
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    TextField(
                      controller: controller.nameC,
                      decoration: InputDecoration(
                          hintText: "Name",
                          filled: true,
                          fillColor: c,
                          border: const OutlineInputBorder()),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: controller.emailC,
                      decoration: InputDecoration(
                          hintText: "Email",
                          filled: true,
                          fillColor: c,
                          border: const OutlineInputBorder()),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: controller.passC,
                      obscureText: true,
                      decoration: InputDecoration(
                          hintText: "Password",
                          filled: true,
                          fillColor: c,
                          border: const OutlineInputBorder()),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: controller.handleSave,
                      style: ElevatedButton.styleFrom(backgroundColor: c),
                      child: const Text("حفظ البيانات"),
                    ),
                  ],
                ),
              ),
              const Divider(),
              // عرض البيانات المخزنة محلياً أسفل الشاشة
              Obx(() => ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: controller.usersList.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: const Icon(Icons.person, color: Colors.purple),
                    title: Text("الاسم: ${controller.usersList[index]['name']}"),
                    subtitle: Text("الإيميل: ${controller.usersList[index]['email']}"),
                  );
                },
              )),
            ],
          ),
        ),
      ),
    );
  }
}
