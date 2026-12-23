import 'package:flutter/material.dart';
import 'snapshot.dart';
import 'package:provider/provider.dart';
class ShopNotifier extends ChangeNotifier {
  Snapshot state = Snapshot();
  void edit(Edit operation) {
    final next = operation(state);
    if (identical(next, state)) return;
    state = next;
    notifyListeners();
  }
}
class ShopDriver {
  final notifier = ShopNotifier();
  Snapshot get current => notifier.state;
  Future<void> edit(Edit operation) async { notifier.edit(operation); }
  Widget build(Widget Function(Snapshot) view) => ChangeNotifierProvider.value(
    value: notifier,
    child: Consumer<ShopNotifier>(builder: (_, value, __) => view(value.state)),
  );
}
