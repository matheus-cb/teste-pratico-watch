import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/shelf_model.dart';
import '../../data/services/shelves_service.dart';

class HomeNotifier extends AsyncNotifier<List<ShelfModel>> {
  final ShelvesService _service = ShelvesService();
  int _currentPage = 1;

  @override
  FutureOr<List<ShelfModel>> build() {
    return _service.getShelves(page: _currentPage);
  }

  Future<void> loadPage(int page) async {
    _currentPage = page;
    ref.invalidateSelf();
    await future;
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }
}

final homeProvider =
    AsyncNotifierProvider<HomeNotifier, List<ShelfModel>>(HomeNotifier.new);
