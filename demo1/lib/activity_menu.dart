import 'package:demo1/node_server_controller.dart';
import 'package:demo1/websocket_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ActivityMenu extends StatelessWidget {
  final nodeController = Get.put(NodeServerController());
  final WebSocketController controller = Get.put(WebSocketController());
  final TextEditingController orderController = TextEditingController();

  ActivityMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("add order"),
        foregroundColor: Colors.white,
        backgroundColor: Colors.deepPurple,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: orderController,
              decoration: InputDecoration(labelText: "Enter Order"),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                if (orderController.text.isNotEmpty) {
                  controller.sendMessage(orderController.text);
                  orderController.clear();
                }
              },
              child: Text("Send Order"),
            ),
            const SizedBox(height: 10),
            // Obx(() {
            //   return Text(
            //     nodeController.isRunning.value
            //         ? ' Server is running'
            //         : 'Server is stopped',
            //     style: TextStyle(fontSize: 16),
            //   );
            // }),
            const SizedBox(height: 10),
            Expanded(
              child: Align(
                alignment: Alignment.bottomRight,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ElevatedButton(
                      onPressed: nodeController.startServer,
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                      child: Text("Start Server"),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: nodeController.stopServer,
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                      child: Text("Stop Server"),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}