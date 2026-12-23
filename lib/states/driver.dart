import 'package:flutter/material.dart';
import 'snapshot.dart';
import 'package:get/get.dart';
class ShopController extends GetxController {
  final state = Snapshot().obs;
  void edit(Edit operation) {
    final next = operation(state.value);
    if (!identical(next, state.value)) state.value = next;
  }
}
class ShopDriver {
  final controller = ShopController();
  Snapshot get current => controller.state.value;
  Future<void> edit(Edit operation) async { controller.edit(operation); }
  Widget build(Widget Function(Snapshot) view) => Obx(() => view(controller.state.value));
}
