import 'package:flutter_riverpod/flutter_riverpod.dart';

class FavoritesState {
  final Set<String> favoriteRestaurantIds;
  final Set<String> favoriteMealIds;

  FavoritesState({
    this.favoriteRestaurantIds = const {},
    this.favoriteMealIds = const {},
  });

  FavoritesState copyWith({
    Set<String>? favoriteRestaurantIds,
    Set<String>? favoriteMealIds,
  }) {
    return FavoritesState(
      favoriteRestaurantIds: favoriteRestaurantIds ?? this.favoriteRestaurantIds,
      favoriteMealIds: favoriteMealIds ?? this.favoriteMealIds,
    );
  }
}

class FavoritesNotifier extends Notifier<FavoritesState> {
  @override
  FavoritesState build() {
    return FavoritesState();
  }

  void toggleRestaurant(String id) {
    final current = state.favoriteRestaurantIds;
    if (current.contains(id)) {
      state = state.copyWith(favoriteRestaurantIds: current.where((i) => i != id).toSet());
    } else {
      state = state.copyWith(favoriteRestaurantIds: {...current, id});
    }
  }

  void toggleMeal(String id) {
    final current = state.favoriteMealIds;
    if (current.contains(id)) {
      state = state.copyWith(favoriteMealIds: current.where((i) => i != id).toSet());
    } else {
      state = state.copyWith(favoriteMealIds: {...current, id});
    }
  }

  bool isRestaurantFavorite(String id) => state.favoriteRestaurantIds.contains(id);
  bool isMealFavorite(String id) => state.favoriteMealIds.contains(id);
}

final favoritesProvider = NotifierProvider<FavoritesNotifier, FavoritesState>(() {
  return FavoritesNotifier();
});
