import '../data/_data.dart';

typedef Edit = Snapshot Function(Snapshot);

/// Immutable data owned by the selected state manager.
class Snapshot {
  Snapshot({this.category = StickerType.all, Map<int, int> quantities = const {},
    Set<int> cart = const {}, Set<int> favorites = const {}, this.light = true})
    : quantities = Map.unmodifiable(quantities), cart = Set.unmodifiable(cart),
      favorites = Set.unmodifiable(favorites);

  final StickerType category;
  final Map<int, int> quantities;
  final Set<int> cart, favorites;
  final bool light;

  int quantity(int id) => quantities[id] ?? 1;
  Snapshot copyWith({StickerType? category, Map<int, int>? quantities,
      Set<int>? cart, Set<int>? favorites, bool? light}) => Snapshot(
    category: category ?? this.category, quantities: quantities ?? this.quantities,
    cart: cart ?? this.cart, favorites: favorites ?? this.favorites, light: light ?? this.light,
  );

  Snapshot select(StickerType value) => value == category ? this : copyWith(category: value);
  Snapshot changeQuantity(int id, int delta) {
    final next = quantity(id) + delta;
    if (next < 1 || delta == 0) return this;
    return copyWith(quantities: {...quantities, id: next});
  }
  Snapshot add(int id) => cart.contains(id) ? this : copyWith(cart: {...cart, id});
  Snapshot remove(int id) {
    if (!cart.contains(id)) return this;
    return copyWith(cart: {...cart}..remove(id), quantities: {...quantities}..remove(id));
  }
  Snapshot checkout() {
    if (cart.isEmpty) return this;
    return copyWith(cart: {}, quantities: {...quantities}..removeWhere((id, _) => cart.contains(id)));
  }
  Snapshot favorite(int id) => copyWith(favorites: favorites.contains(id)
    ? ({...favorites}..remove(id)) : {...favorites, id});
  Snapshot toggleTheme() => copyWith(light: !light);
}
