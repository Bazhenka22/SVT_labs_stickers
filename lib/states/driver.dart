import 'package:flutter/material.dart';
import 'snapshot.dart';
import 'package:mobx/mobx.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
class ShopStore {
  final Observable<Snapshot> state = Observable(Snapshot());
  void edit(Edit operation) => runInAction(() {
    final next = operation(state.value);
    if (!identical(next, state.value)) state.value = next;
  });
}
class ShopDriver {
  final store = ShopStore();
  Snapshot get current => store.state.value;
  Future<void> edit(Edit operation) async { store.edit(operation); }
  Widget build(Widget Function(Snapshot) view) => Observer(builder: (_) => view(store.state.value));
}
