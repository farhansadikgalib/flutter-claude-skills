import 'package:dio/dio.dart';

import 'dart_result_errors.dart';
import 'shared.dart';

// #region skill
Dio buildDio({required String baseUrl}) => Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 20),
      ),
    );

class ItemApi {
  const ItemApi(this._dio);
  final Dio _dio;

  Future<Result<Item>> byId(String id, {CancelToken? cancel}) async {
    try {
      final res = await _dio.get<Map<String, dynamic>>(
        '/items/${Uri.encodeComponent(id)}',
        cancelToken: cancel,
      );
      return Ok(Item.fromJson(res.data!));
    } on DioException catch (e) {
      return Err(toAppError(e)); // the only place that knows about Dio
    }
  }
}

AppError toAppError(DioException e) => switch (e.response?.statusCode) {
      401 => const AppError('Please sign in again.'),
      404 => const AppError('That no longer exists.'),
      int code when code >= 500 => const AppError('Our server had a problem.'),
      null => const AppError('Check your connection and try again.'),
      _ => const AppError('Something went wrong.'),
    };
// #endregion
