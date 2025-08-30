import 'package:demo2/controller_food_list.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ActivityFoodList extends StatelessWidget {
  ActivityFoodList({super.key});

  final ControllerFoodList controller = Get.put(ControllerFoodList(), permanent: true);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Orders"),
        foregroundColor: Colors.white,
        backgroundColor: Colors.deepPurple,
        centerTitle: true,
      ),
      body: Obx(() {
        if (controller.orders.isEmpty) {
          return Center(child: Text("Waiting for orders..."));
        }

        return Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: controller.orders.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(controller.orders[index]),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ElevatedButton(
                onPressed: () => controller.orders.add("Manual test order"),
                child: Text("Add Test Order"),
              ),
            ),
          ],
        );
      }),
    );
  }
}