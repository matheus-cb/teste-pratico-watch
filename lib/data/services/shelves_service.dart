import 'package:dio/dio.dart';

import '../../core/constants/api_constants.dart';
import '../../core/errors/app_exception.dart';
import '../models/shelf_model.dart';

class ShelvesService {
  final Dio dio;

  ShelvesService({Dio? dio})
      : dio = dio ??
            Dio(BaseOptions(
              connectTimeout: ApiConstants.connectTimeout,
              receiveTimeout: ApiConstants.connectTimeout,
            ));

  Future<List<ShelfModel>> getShelves({int page = 1}) async {
    try {
      final response = await dio.get(
        ApiConstants.shelvesUrl,
        queryParameters: {'page': page},
      );

      if (response.statusCode != 200) {
        throw AppException.server(
          statusCode: response.statusCode,
        );
      }

      final List<dynamic> jsonList = response.data as List<dynamic>;

      final shelves = jsonList
          .map((json) => ShelfModel.fromJson(json as Map<String, dynamic>))
          .where((shelf) => shelf.layout != null)
          .toList()
        ..sort((a, b) => a.position.compareTo(b.position));

      return shelves;
    } on AppException {
      rethrow;
    } on DioException catch (e) {
      throw AppException.network(e.message);
    } on FormatException {
      throw AppException.parse();
    } on TypeError {
      throw AppException.parse();
    } catch (_) {
      throw AppException.parse();
    }
  }
}
