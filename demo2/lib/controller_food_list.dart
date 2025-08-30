
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

class ControllerFoodList extends GetxController {
  final channel = WebSocketChannel.connect(
    Uri.parse('ws://192.168.29.195:8080'),
  );

  final RxList<String> orders = <String>[].obs;


  @override
  void onInit() {
    super.onInit();

    channel.stream.listen(
          (data) {
        debugPrint("🔔 Received in demo2: $data");
        orders.add(data.toString().trim());
      },
      onError: (error) {
        debugPrint("❌ WebSocket error: $error");
        orders.add("Connection error: $error");
      },
      onDone: () {
        debugPrint("⚠️ WebSocket connection closed");
        orders.add("Connection closed");
      },
    );
  }

  @override
  void onClose() {
    channel.sink.close();
    super.onClose();
  }
}