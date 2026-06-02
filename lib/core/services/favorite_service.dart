import 'package:hive_flutter/hive_flutter.dart';

class FavoriteService {
  static const String _boxName = 'favorites';
  static const String _key = 'favoriteIds';

  Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox(_boxName);
  }

  List<int> getFavorites() {
    final box = Hive.box(_boxName);
    return List<int>.from(box.get(_key, defaultValue: <int>[]) ?? []);
  }

  Future<void> saveFavorites(List<int> ids) async {
    final box = Hive.box(_boxName);
    await box.put(_key, ids);
  }
}
