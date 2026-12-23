import 'package:flutter_test/flutter_test.dart';
import 'package:sun_stickers/data/_data.dart';
import 'package:sun_stickers/states/_states.dart';

void main() {
  final state = StickerState();
  setUp(() async {
    await state.onCheckOutTap();
    for (final sticker in state.stickers) {
      sticker.quantity = 1;
      sticker.isFavorite = false;
    }
    await state.onCategoryTap(state.categories.first);
    state.isLight.value = true;
  });
  test('Category and catalog', () async {
    final category = state.categories.firstWhere((e) => e.type == StickerType.toy);
    await state.onCategoryTap(category);
    expect(state.categories.where((e) => e.isSelected), [category]);
    expect(state.stickersByCategory, isNotEmpty);
    expect(state.stickersByCategory.every((e) => e.type == StickerType.toy), true);
    await state.onCategoryTap(state.categories.first);
    expect(state.stickersByCategory.length, 22);
  });
  test('Quantity and subtotal', () async {
    final balloon = state.stickers.firstWhere((e) => e.name == 'Balloon');
    final ball = state.stickers.firstWhere((e) => e.name == 'Ball');
    await state.onDecreaseQuantityTap(balloon);
    expect(balloon.quantity, 1);
    await state.onIncreaseQuantityTap(balloon);
    await state.onAddToCartTap(balloon);
    await state.onAddToCartTap(ball);
    expect(state.stickerPrice(balloon), '40.0');
    expect(state.subtotal, 55.0);
    await state.onRemoveFromCartTap(balloon);
    expect(balloon.quantity, 1);
    expect(state.subtotal, 15.0);
    await state.onCheckOutTap();
    expect(state.cart, isEmpty);
    expect(state.subtotal, 0.0);
  });
  test('Favorites and theme', () async {
    final sticker = state.stickers.first;
    await state.onAddRemoveFavoriteTap(sticker);
    expect(state.favorite, contains(sticker));
    state.toggleTheme();
    expect(state.isLight.value, false);
    await state.onCheckOutTap();
    expect(state.favorite, contains(sticker));
    expect(state.isLight.value, false);
    await state.onAddRemoveFavoriteTap(sticker);
    expect(state.favorite, isEmpty);
  });
}
