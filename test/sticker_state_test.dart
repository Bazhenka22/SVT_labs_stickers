import 'package:flutter_test/flutter_test.dart';
import 'package:sun_stickers/data/_data.dart';
import 'package:sun_stickers/states/snapshot.dart';
import 'package:sun_stickers/states/_states.dart';

void main() {
  test('Snapshot is immutable and operations preserve unrelated data', () {
    final initial = Snapshot();
    final selected = initial.select(StickerType.toy);
    final order = selected.changeQuantity(3, 1).add(3).add(2).favorite(3).toggleTheme();
    expect(initial.category, StickerType.all);
    expect(initial.cart, isEmpty);
    expect(order.quantity(3), 2);
    expect(order.changeQuantity(9, -1), same(order));
    final done = order.checkout();
    expect(done.cart, isEmpty);
    expect(done.quantity(3), 1);
    expect(done.favorites, contains(3));
    expect(done.light, false);
    expect(done.category, StickerType.toy);
  });

  test('Selected state manager processes catalog, cart and favorites', () async {
    final state = StickerState();
    await state.onCategoryTap(state.categories.firstWhere((s) => s.type == StickerType.toy));
    expect(state.stickersByCategory.every((s) => s.type == StickerType.toy), true);
    final balloon = state.stickerById(3);
    final ball = state.stickerById(2);
    await state.onIncreaseQuantityTap(balloon);
    await state.onAddToCartTap(balloon);
    await state.onAddToCartTap(ball);
    expect(state.subtotal, 55.0);
    await state.onRemoveFromCartTap(balloon);
    expect(state.subtotal, 15.0);
    await state.onAddRemoveFavoriteTap(balloon);
    await state.onCheckOutTap();
    expect(state.cart, isEmpty);
    expect(state.favorite.map((s) => s.id), contains(3));
  });
}
