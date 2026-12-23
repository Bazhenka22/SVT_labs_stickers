import 'package:flutter/material.dart';
import 'snapshot.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
class ShopNotifier extends StateNotifier<Snapshot> {
  ShopNotifier() : super(Snapshot());
  void edit(Edit operation) {
    final next = operation(state);
    if (!identical(next, state)) state = next;
  }
}
final shopProvider = StateNotifierProvider<ShopNotifier, Snapshot>((ref) => ShopNotifier());
class ShopDriver {
  final container = ProviderContainer();
  Snapshot get current => container.read(shopProvider);
  Future<void> edit(Edit operation) async { container.read(shopProvider.notifier).edit(operation); }
  Widget build(Widget Function(Snapshot) view) => UncontrolledProviderScope(
    container: container,
    child: Consumer(builder: (_, ref, __) => view(ref.watch(shopProvider))),
  );
}
