import 'package:flutter/material.dart';
import 'snapshot.dart';
import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
class ShopEvent {
  ShopEvent(this.operation);
  final Edit operation;
  final completed = Completer<void>();
}
class ShopBloc extends Bloc<ShopEvent, Snapshot> {
  ShopBloc() : super(Snapshot()) {
    on<ShopEvent>((event, emit) {
      final next = event.operation(state);
      if (!identical(next, state)) emit(next);
      event.completed.complete();
    }, transformer: (events, mapper) => events.asyncExpand(mapper));
  }
}
class ShopDriver {
  final bloc = ShopBloc();
  Snapshot get current => bloc.state;
  Future<void> edit(Edit operation) {
    final event = ShopEvent(operation);
    bloc.add(event);
    return event.completed.future;
  }
  Widget build(Widget Function(Snapshot) view) => BlocBuilder<ShopBloc, Snapshot>(
    bloc: bloc, builder: (_, state) => view(state));
}
