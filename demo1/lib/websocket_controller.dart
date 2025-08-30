import 'package:get/get.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

class WebSocketController extends GetxController {
  final channel = WebSocketChannel.connect(Uri.parse('ws://192.168.29.195:8080'));
  final RxList<String> logs = <String>[].obs;

  void sendMessage(String message) {
    channel.sink.add(message);
    logs.add("Sent: $message");
  }

  @override
  void onInit() {
    super.onInit();
    channel.stream.listen((data) {
      logs.add("Received: $data");
    });
  }

  @override
  void onClose() {
    channel.sink.close();
    super.onClose();
  }
}