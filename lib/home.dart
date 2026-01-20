import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:homework3/add_prom_items.dart';
import 'package:homework3/login_page.dart';
import 'login_page.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  Widget buildListTile(String txtKey, IconData icon, Widget page) {
    return ListTile(
      title: Text(txtKey.tr),
      leading: Icon(icon),
      trailing: const Icon(Icons.arrow_forward_ios, size: 14),
      onTap: () => Get.to(() => page),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: Text("title".tr),
      ),
      drawer: Drawer(
        width: MediaQuery.of(context).size.width / 1.5,
        child: ListView(
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.deepPurple),
              child: Column(
                children: [
                  CircleAvatar(radius: 35, backgroundColor: Colors.white, child: Icon(Icons.person)),
                  SizedBox(height: 10),
                  Text("Gmail", style: TextStyle(color: Colors.white, fontSize: 18)),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.brightness_6),
              title: Text("theme".tr),
              onTap: () => Get.changeThemeMode(Get.isDarkMode ? ThemeMode.light : ThemeMode.dark),
            ),
            ListTile(
              leading: const Icon(Icons.language),
              title: Text("lang".tr),
              onTap: () {
                Get.updateLocale(Get.locale?.languageCode == 'ar'
                    ? const Locale('en')
                    : const Locale('ar'));
              },
            ),
            const Divider(),
            buildListTile("primary", Icons.padding_outlined, const Home()),
            buildListTile("promos", Icons.shop, const AddPromoItems()),
            buildListTile("social", Icons.shopping_bag_outlined, const Home()),
            buildListTile("updates", Icons.send, const Home()),
            buildListTile("starred", Icons.star_border, const Home()),
            buildListTile("sent", Icons.send, const Home()),
            buildListTile("spam", Icons.report_gmailerrorred, const Home()),
            buildListTile("trash", Icons.delete, const Home()),
            buildListTile("settings", Icons.settings, const Home()),
            const Divider(),
            buildListTile("login_btn", Icons.logout, const Login()),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(icon: const Icon(Icons.videocam_outlined), label: "meet".tr),
          BottomNavigationBarItem(icon: const Icon(Icons.email), label: "mail".tr),
        ],
      ),
    );
  }
}
