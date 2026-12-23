import 'package:flutter/material.dart';
import 'snapshot.dart';
import 'package:redux/redux.dart';
import 'package:flutter_redux/flutter_redux.dart';
class ShopAction {
  ShopAction(this.operation);
  final Edit operation;
}
Snapshot reducer(Snapshot state, dynamic action) =>
    action is ShopAction ? action.operation(state) : state;
class ShopDriver {
  final store = Store<Snapshot>(reducer, initialState: Snapshot());
  Snapshot get current => store.state;
  Future<void> edit(Edit operation) async { store.dispatch(ShopAction(operation)); }
  Widget build(Widget Function(Snapshot) view) => StoreProvider<Snapshot>(
    store: store,
    child: StoreConnector<Snapshot, Snapshot>(
      converter: (store) => store.state, distinct: true,
      builder: (_, state) => view(state),
    ),
  );
}
