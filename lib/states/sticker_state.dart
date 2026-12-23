import 'package:flutter/material.dart';
import '../data/_data.dart';
import '../ui/_ui.dart';

class StickerState {
  StickerState._();
  static final _instance = StickerState._();
  factory StickerState() => _instance;

  final cartKey = GlobalKey<CartScreenState>();
  final favoriteKey = GlobalKey<FavoriteScreenState>();
  final List<StickerCategory> categories = AppData.categories;
  final List<Sticker> stickers = AppData.stickers;
  List<Sticker> stickersByCategory = AppData.stickers;
  List<Sticker> get cart => stickers.where((e) => e.cart).toList();
  List<Sticker> get favorite => stickers.where((e) => e.isFavorite).toList();
  final ValueNotifier<bool> isLight = ValueNotifier(true);

  Future<void> onCategoryTap(StickerCategory category) async {
    for (final item in categories) {
      item.isSelected = item.type == category.type;
    }
    stickersByCategory = category.type == StickerType.all
        ? stickers
        : stickers.where((e) => e.type == category.type).toList();
  }
  Future<void> onIncreaseQuantityTap(Sticker sticker) async {
    sticker.quantity++;
    cartKey.currentState?.update();
  }
  Future<void> onDecreaseQuantityTap(Sticker sticker) async {
    if (sticker.quantity <= 1) return;
    sticker.quantity--;
    cartKey.currentState?.update();
  }
  Future<void> onAddToCartTap(Sticker sticker) async {
    sticker.cart = true;
    cartKey.currentState?.update();
  }
  Future<void> onRemoveFromCartTap(Sticker sticker) async {
    sticker.cart = false;
    sticker.quantity = 1;
    cartKey.currentState?.update();
  }
  Future<void> onCheckOutTap() async {
    for (final sticker in cart) {
      sticker.cart = false;
      sticker.quantity = 1;
    }
    cartKey.currentState?.update();
  }
  Future<void> onAddRemoveFavoriteTap(Sticker sticker) async {
    sticker.isFavorite = !sticker.isFavorite;
    favoriteKey.currentState?.update();
  }
  void toggleTheme() { isLight.value = !isLight.value; }
  String stickerPrice(Sticker sticker) => (sticker.quantity * sticker.price).toString();
  double get subtotal => cart.fold<double>(0.0, (sum, e) => sum + e.price * e.quantity);
}
