# HiTechCloud Storage — Dart SDK

Pure Dart client (Dart 3.3+, null safety) on the `http` package: Dart VM, server and every Flutter platform (Android, iOS, web, desktop). Package `hitechcloud_storage`.

## Install

From the git tag:

```yaml
dependencies:
  hitechcloud_storage:
    git:
      url: https://github.com/hitechcloudvn/hitechcloud-storage-sdk.git
      path: dart
      ref: v0.2.1
```

From pub.dev (once publishing is switched on): `dart pub add hitechcloud_storage` or `flutter pub add hitechcloud_storage`.

## Quick start

```dart
import 'package:hitechcloud_storage/hitechcloud_storage.dart';

Future<void> main() async {
  final client = Storage(const ClientOptions(apiKey: 'your key'));
  try {
    final result = await client.services.service();
    print(result);
  } on ApiException catch (e) {
    print('HTTP ${e.status} ${e.code}: ${e.message}');
  } finally {
    client.close();
  }
}
```

`ClientOptions()` with no arguments reads `HITECHCLOUD_*` from the environment on the Dart VM and Flutter mobile/desktop (there is no environment on the web: pass the values explicitly). Endpoint methods are grouped by resource (`client.<group>.<method>(pathParams..., params: {...})`) and return the decoded JSON (`Map<String, dynamic>` for objects), `Uint8List` or `String`. Use `client.request(method, path, RequestOptions(...))` for any other path; pass your own `http.Client` in `ClientOptions.httpClient` for proxies or Flutter adapters.

Errors: `ApiException` with `status`, `code`, `message`, `body`, `headers`; subclasses `AuthenticationException` (401), `PermissionDeniedException` (403), `NotFoundException` (404), `ConflictException` (409), `ValidationException` (400/422), `RateLimitException` (429, `retryAfter`), `ServerException` (5xx), `NetworkException` / `RequestTimeoutException`, `ConfigurationException`.

Example: [`example/example.dart`](example/example.dart). Check and test: `dart pub get && dart analyze && dart test`. See the repository [README](../README.md) for the full guide.
