import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:latihan_api/controllers/bottomnav_controller.dart';
import 'package:latihan_api/pages/food_page.dart';
import 'package:latihan_api/pages/premiere_table_page.dart';
import 'package:latihan_api/pages/profile_page.dart';

class BottomNavExample extends StatelessWidget {
  final BottomnavController controller = Get.put(BottomnavController());

  final List<Widget> pages = [FoodPage(), PremiereTablePage(), ProfilePage()];

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        body: pages[controller.selectedIndex.value],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: controller.selectedIndex.value,
          onTap: controller.changeTab,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.food_bank), label: "Food"),
            BottomNavigationBarItem(
              icon: Icon(Icons.sports_football),
              label: "Football",
            ),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
          ],
        ),
      ),
    );
  }
}
