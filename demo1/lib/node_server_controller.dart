import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NodeServerController extends GetxController {
  Process? _serverProcess;
  final RxBool isRunning = false.obs;

  void startServer() async {
    if (isRunning.value) return;

    try {
      final serverPath ='D:/backend/server.js'; // Update if needed
      debugPrint("Looking for server.js at: $serverPath");

      _serverProcess = await Process.start('node', [serverPath]);

      isRunning.value = true;

      _serverProcess!.stdout.transform(SystemEncoding().decoder).listen((data) {
        debugPrint("Node stdout: $data");
      });

      _serverProcess!.stderr.transform(SystemEncoding().decoder).listen((data) {
        debugPrint("Node stderr: $data");
      });

      _serverProcess!.exitCode.then((code) {
        debugPrint("Node process exited with code: $code");
        isRunning.value = false;
      });
    } catch (e) {
      debugPrint("❌ Failed to start server: $e");
      isRunning.value = false;
    }
  }

  void stopServer() {
    if (_serverProcess != null && isRunning.value) {
      _serverProcess!.kill();
      isRunning.value = false;
      debugPrint("🛑 Server stopped");
    }
  }
}