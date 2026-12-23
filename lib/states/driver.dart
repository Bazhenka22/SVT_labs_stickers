import 'package:flutter/material.dart';
import 'snapshot.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
class ShopCubit extends Cubit<Snapshot> {
  ShopCubit() : super(Snapshot());
  void edit(Edit operation) {
    final next = operation(state);
    if (!identical(next, state)) emit(next);
  }
}
class ShopDriver {
  final cubit = ShopCubit();
  Snapshot get current => cubit.state;
  Future<void> edit(Edit operation) async { cubit.edit(operation); }
  Widget build(Widget Function(Snapshot) view) => BlocBuilder<ShopCubit, Snapshot>(
    bloc: cubit, builder: (_, state) => view(state));
}
