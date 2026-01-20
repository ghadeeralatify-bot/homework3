import 'package:flutter/material.dart';
import 'package:get/get.dart';


class PromoController extends GetxController {

  var promoItems = ['خصم 50% على الإلكترونيات', 'قسيمة شحن مجاني'].obs;

  final TextEditingController promoController = TextEditingController();


  var promoIndexToUpdate = (-1).obs;

  void handlePromoAction() {
    final String currentPromo = promoController.text.trim();
    if (currentPromo.isEmpty) return;

    if (promoIndexToUpdate.value != -1) {

      promoItems[promoIndexToUpdate.value] = currentPromo;
      promoIndexToUpdate.value = -1;
    } else {

      if (!promoItems.contains(currentPromo)) {
        promoItems.add(currentPromo);
      }
    }
    promoController.clear();
  }

  void deleteItem(int index) {
    promoItems.removeAt(index);
  }

  void prepareUpdate(int index) {
    promoController.text = promoItems[index];
    promoIndexToUpdate.value = index;
  }
}

// 2. الواجهة (View): تعرض البيانات وتتفاعل مع المستخدم
class AddPromoItems extends StatelessWidget {
  const AddPromoItems({super.key});

  @override
  Widget build(BuildContext context) {
    // استدعاء المتحكم
    final PromoController c = Get.put(PromoController());

    return Scaffold(
      appBar: AppBar(
        title: const Text("العروض الترويجية"),
        backgroundColor: Colors.deepPurple,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              controller: c.promoController,
              decoration: const InputDecoration(
                labelText: "أدخل تفاصيل العرض الترويجي",
                prefixIcon: Icon(Icons.local_offer),
                border: OutlineInputBorder(),
              ),
              onSubmitted: (value) => c.handlePromoAction(),
            ),
          ),
          // زر الإضافة/التعديل يتغير نصّه تلقائياً باستخدام Obx
          Obx(() => ElevatedButton(
            onPressed: c.handlePromoAction,
            style: ElevatedButton.styleFrom(backgroundColor: Colors.amber),
            child: Text(c.promoIndexToUpdate.value != -1 ? "تعديل العرض" : "إضافة عرض"),
          )),
          const Divider(),
          Expanded(
            // استخدام Obx لتحديث القائمة فوراً عند أي تغيير
            child: Obx(() => ListView.builder(
              itemCount: c.promoItems.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  child: ListTile(
                    title: Text(c.promoItems[index]),
                    leading: const Icon(Icons.sell, color: Colors.red),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue),
                          onPressed: () => c.prepareUpdate(index),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.grey),
                          onPressed: () => c.deleteItem(index),
                        ),
                      ],
                    ),
                  ),
                );
              },
            )),
          ),
        ],
      ),
    );
  }
}
