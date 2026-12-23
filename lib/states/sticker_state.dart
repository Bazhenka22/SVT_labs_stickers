import 'package:flutter/material.dart';
import '../data/_data.dart';
import 'snapshot.dart';
import 'driver.dart';

class StickerState {
  StickerState._();
  static final StickerState _instance = StickerState._();
  factory StickerState() => _instance;
  final driver = ShopDriver();

  Snapshot get current => driver.current;
  List<StickerCategory> get categories => AppData.categories
    .map((item) => StickerCategory(item.type, item.type == current.category)).toList();
  Sticker _view(Sticker s) => Sticker(s.id, s.image, s.name, s.price,
    current.quantity(s.id), current.favorites.contains(s.id), s.description,
    s.score, s.type, s.voter, current.cart.contains(s.id));
  List<Sticker> get stickers => AppData.stickers.map(_view).toList();
  Sticker stickerById(int id) => _view(AppData.stickers.firstWhere((s) => s.id == id));
  List<Sticker> get stickersByCategory => stickers.where(
      (s) => current.category == StickerType.all || s.type == current.category).toList();
  List<Sticker> get cart => stickers.where((s) => s.cart).toList();
  List<Sticker> get favorite => stickers.where((s) => s.isFavorite).toList();

  Future<void> onCategoryTap(StickerCategory s) => driver.edit((state) => state.select(s.type));
  Future<void> onIncreaseQuantityTap(Sticker s) => driver.edit((state) => state.changeQuantity(s.id, 1));
  Future<void> onDecreaseQuantityTap(Sticker s) => driver.edit((state) => state.changeQuantity(s.id, -1));
  Future<void> onAddToCartTap(Sticker s) => driver.edit((state) => state.add(s.id));
  Future<void> onRemoveFromCartTap(Sticker s) => driver.edit((state) => state.remove(s.id));
  Future<void> onCheckOutTap() => driver.edit((state) => state.checkout());
  Future<void> onAddRemoveFavoriteTap(Sticker s) => driver.edit((state) => state.favorite(s.id));
  void toggleTheme() { driver.edit((state) => state.toggleTheme()); }
  String stickerPrice(Sticker s) => (current.quantity(s.id) * s.price).toString();
  double get subtotal => cart.fold<double>(0, (sum, s) => sum + s.price * s.quantity);
}

/// Propagates updates to all original screens, including a pushed detail route.
class StickerScope extends InheritedWidget {
  const StickerScope({super.key, required this.snapshot, required super.child});
  final Snapshot snapshot;
  static Snapshot watch(BuildContext context) => context.dependOnInheritedWidgetOfExactType<StickerScope>()!.snapshot;
  @override
  bool updateShouldNotify(StickerScope oldWidget) => !identical(snapshot, oldWidget.snapshot);
}
