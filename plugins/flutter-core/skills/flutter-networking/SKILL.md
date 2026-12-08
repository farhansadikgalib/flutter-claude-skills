---
name: flutter-networking
description: Keep Flutter HTTP code safe and in one place. Use when calling an API, adding an endpoint, or when the user mentions Dio, http, REST, timeouts, retries, tokens, interceptors or a failing request.
allowed-tools: Read, Edit, Grep, Bash(flutter analyze *), Bash(flutter test *)
---

## Rules
- One configured `Dio`, injected. Never `Dio()` inside a repository or a widget.
- Every client sets connect and receive timeouts. The default is to wait forever.
- `DioException` is translated to an app error in the API class. Nothing above it
  imports Dio.
- Retry only idempotent requests. A retried POST can charge someone twice.
- Token refresh uses `QueuedInterceptor`, so ten 401s cause one refresh. The
  refresh call uses a separate `Dio`, or it deadlocks on its own queue.
- Cancel requests when their screen goes away.
- Never log headers or bodies in release. Tokens live in secure storage, not
  `SharedPreferences`.
- Build URLs with `queryParameters` and `Uri.encodeComponent`, not interpolation.

## Verify before finishing
- Grep `lib/` for `Dio(`. There should be one hit per base URL.
- Test one success, one 401, one 500 and one timeout, with the adapter faked.

## Example
```dart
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
```
