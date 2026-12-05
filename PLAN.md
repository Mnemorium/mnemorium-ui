# Mnemorium UI Engineering Architecture and Quality Strategy Plan

## Table of Contents

- [1. Executive Context and Architectural Foundation](#1-executive-context-and-architectural-foundation)
- [2. Automated Data Layer, DTO Generation, and Caching](#2-automated-data-layer-dto-generation-and-caching)
- [3. Code Style and Engineering Standards](#3-code-style-and-engineering-standards)
- [4. Testing and Quality Assurance Strategy](#4-testing-and-quality-assurance-strategy)
- [5. Continuous Integration and Development Pipeline](#5-continuous-integration-and-development-pipeline)
- [6. Key Takeaways and Best Practices](#6-key-takeaways-and-best-practices)

## 1. Executive Context and Architectural Foundation

Our core engineering philosophy balances developer productivity with rigorous system verification. We prioritize
contract-driven development, automated code generation, and targeted testing over manual boilerplate and brittle 100% UI
coverage targets.

```text
+-----------------------------------------------------------------------------+
|                                  UI LAYER                                   |
|   lib/ui/<feature>/widgets/          <--->   lib/ui/<feature>/view_models/  |
+-----------------------------------------------------------------------------+
                                      |
                                      v  (Unidirectional Data Flow)
+-----------------------------------------------------------------------------+
|                                DOMAIN LAYER                                 |
|   lib/domain/models/                 <--->   lib/domain/repositories/       |
+-----------------------------------------------------------------------------+
                                      ^
                                      |  (Result<T> Abstraction)
+-----------------------------------------------------------------------------+
|                                 DATA LAYER                                  |
|   lib/data/repositories/             <--->   lib/data/services/             |
|                                              lib/data/model/api/        |
|                                              media_cache_manager            |
+-----------------------------------------------------------------------------+
                                      ^
                                      |  (HTTP REST / HAL+JSON)
                         [ hand-written HAL client ]
                                      ^
                                      |  (models generated from the pin)
                         [ script/sync_api_contract.sh ]
                                      ^
                                      |
            backend/openapi.json + backend/contract.json
```

### Architectural Component Responsibilities

The Mnemorium UI directory structure enforces a strict separation of concerns across distinct layers:

| Layer / Directory        | Primary Role                                                                                                                          | Testing and Verification Strategy                                                         |
| ------------------------ | ------------------------------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------- |
| `lib/domain/`            | Pure Dart business entities, repository interfaces, and use-cases. Completely independent of Flutter or network frameworks.           | Unit tests (`test/domain/`) targeting 90%+ branch coverage.                               |
| `lib/data/model/api/`    | Strongly-typed DTOs generated from the pinned `backend/openapi.json`; models only, no HTTP client.                                    | Round-trip smoke test (`test/data/model/api_test.dart`) and the contract drift check.     |
| `lib/data/services/`     | Low-level REST API clients — including the hand-written HAL-aware client — and `media_cache_manager` adapters for media handling.     | Unit tests with HTTP adapters and integration tests against the pinned backend container. |
| `lib/data/repositories/` | Concrete repository implementations bridging services to domain interfaces, mapping raw DTOs to domain models wrapped in `Result<T>`. | Repository contract verification tests (`test/data/repositories/`).                       |
| `lib/ui/<feature>/`      | Feature-based ViewModels (`view_models/`) managing UI state via `Command` abstractions, and views (`widgets/`).                       | ViewModel unit tests (`test/ui/`) and widget interaction tests.                           |
| `testing/fakes/`         | In-memory fake repository implementations and fixtures used across unit and integration test suites.                                  | Verified against domain repository contracts.                                             |

## 2. Automated Data Layer, DTO Generation, and Caching

To prevent manual parsing errors, drift between backend specs and frontend models, and tedious DTO boilerplate,
Mnemorium UI adopts a contract-first development workflow powered by `openapi-generator-cli` alongside specialized local
caching tooling.

### OpenAPI Generator Workflow

Our backend publishes an `openapi.json` document per release, describing every REST endpoint, request and response
payload, and schema. The client pins that document in `backend/openapi.json` and compiles its model schemas into
strongly-typed Dart DTOs. The HTTP client stays hand-written so it can use the HAL links and embedded resources the
document describes; the generator only produces models.

```text
[ backend release: openapi.json ]
           |
           v
[ script/sync_api_contract.sh ]  (fetch, verify, pin, dart-dio models only)
           |
           +--> backend/openapi.json + backend/contract.json
           +--> DTO models --> lib/data/model/api/ (+ .g.dart)
           +--> HAL client  --> lib/data/services/          (hand-written)
```

### Generator Configuration and Pipeline Integration

The pipeline is pinned twice: the wrapper by `script/sync_api_contract.sh`, and the generator jar by `openapitools.json`
(`7.28.0`). The `dart-dio` target generates models only, with `pubName=ui`, `sourceFolder=data/model` and
`modelPackage=api`, so the imports are `package:ui/data/model/api/...` and no copying is needed.

#### Sync Script

`script/sync_api_contract.sh` is the only writer of the generated directory. `sync` fetches the release asset (or reads
`--file`), verifies the digest and the version, pretty-prints the document, writes the manifest, generates the models,
runs `build_runner` and formats the output. `check` regenerates from the pinned document and fails on any drift.

```bash
# Pin a release and regenerate the models
script/sync_api_contract.sh sync --tag v0.40.8

# Prove the committed models match the pin (the CI drift job)
script/sync_api_contract.sh check
```

See [docs/development/ApiContract.md](docs/development/ApiContract.md) for the triggers, the pull request and the
bootstrap.

#### Service Integration and `Result<T>` Mapping

Generated DTO classes (`lib/data/model/api/`) strictly model API network payloads. Concrete repository implementations
in `lib/data/repositories/` convert these raw DTOs into domain objects while handling network exceptions via a
functional `Result<T>` pattern:

```dart
import 'package:mnemorium_ui/data/model/user_dto.dart';
import 'package:mnemorium_ui/data/services/user_api_service.dart';
import 'package:mnemorium_ui/domain/models/user.dart';
import 'package:mnemorium_ui/domain/repositories/user_repository.dart';
import 'package:mnemorium_ui/utils/result.dart';

class UserRepositoryApi implements UserRepository {
  final UserApiService _apiService;

  UserRepositoryApi({required UserApiService apiService})
    : _apiService = apiService;

  @override
  Future<Result<User>> getUserProfile(String userId) async {
    try {
      final UserDto dto = await _apiService.getUserById(userId);
      final User domainUser = dto.toDomain(); // DTO to Domain transformation
      return Result.ok(domainUser);
    } catch (error, stackTrace) {
      return Result.error(Exception('Failed to fetch profile: $error'));
    }
  }
}
```

### Backend Container for Integration Tests

Service integration tests run against the real backend, not a mock server or a set of golden JSON responses. The
container is the released image the contract already points at: `wpelletier/mnemorium:<version>`, where `<version>` is
the `version` field of `backend/contract.json` (today `0.40.7`, tag `v0.40.7`). One pin therefore drives both the
generated models and the API the tests exercise, so a suite cannot pass against a contract the client no longer targets.

- **Harness**: the lifecycle is owned by [Testcontainers for Dart](https://pub.dev/packages/testcontainers_dart)
  (`testcontainers_dart`, a dev dependency) instead of a shell wrapper around `docker run`. A shared `ContainerConfig`
  names the image and publishes container port `4080`; `Testcontainers.run` pulls the tag only when the daemon lacks it,
  and each test or suite registers `addTearDown(container.terminate)` immediately after startup.
- **Ready**: `Wait.forHttp(port: 4080, path: '/health', statusCode: 200)` gates the suite on the health endpoint rather
  than an open socket.
- **Address**: the suite builds the base URL from `container.host` and `await container.mappedPort(4080)`, so no test
  hard-codes a host or a host port. `MNEMORIUM_BASE_URL` overrides the generated URL when a developer points the suite
  at an already-running instance.
- **Data**: the published image is unseeded. The suite reads `container.logs()` for the one-time setup token printed on
  first start, exchanges it for a Root Admin credential at `POST /api/v1/setup`, then creates the media and library rows
  it needs through the API. A test that needs a seeded profile builds the backend checkout with the `test-seed` feature
  instead; that image stays local and never replaces the released tag named by the pin.
- **Cleanup**: `terminate()` removes the container and its anonymous volumes, and Ryuk removes anything a crashed run
  left behind. The Docker daemon must be reachable through the Docker Engine API (`DOCKER_HOST` or the local socket);
  the Docker CLI is not required.
- **Version skew**: an image tag that does not match `backend/contract.json` fails the run before the first test. The
  contract sync pull request therefore moves the container tag and the generated models together.
- **No canned fixtures**: response bodies are recorded from a live call, and assertions target the typed models and HAL
  links rather than a checked-in copy of the bytes.

The generated models stay proven independently by `test/data/model/api_test.dart`, which round-trips a representative
HAL payload through the library without needing a container.

### Local Media Caching Strategy

To reduce network overhead, accelerate image/file rendering, and provide offline availability across Desktop Linux,
Android, and Desktop Windows, Mnemorium UI incorporates `media_cache_manager` within the data layer
(`lib/data/services/` and `lib/data/repositories/`).

#### Permanent vs. Temporary Storage Policies

`media_cache_manager` is configured according to resource lifecycle requirements:

- **Temporary Caching** (`CacheType.temporary`): Used for volatile or session-bound media (e.g., dynamic avatars,
  thumbnail previews, temporary attachments). Files are stored in OS-managed cache directories and subject to
  Time-To-Live (TTL) expiration or automatic system disk cleanup.
- **Permanent Caching** (`CacheType.permanent`): Used for essential offline media assets (e.g., downloaded documents,
  user-pinned assets, core application media). Files are stored in permanent application document storage and persist
  across application restarts until explicitly evicted by repository logic.

#### Repository Implementation Example

```dart
import 'dart:io';

import 'package:media_cache_manager/media_cache_manager.dart';
import 'package:mnemorium_ui/domain/repositories/media_repository.dart';
import 'package:mnemorium_ui/utils/result.dart';

class MediaRepositoryCache implements MediaRepository {
  @override
  Future<Result<File>> getMediaFile({
    required String url,
    bool isPermanent = false,
  }) async {
    try {
      final file = await DownloadMediaManager.downloadMedia(
        url: url,
        cacheType: isPermanent ? CacheType.permanent : CacheType.temporary,
      );
      if (file != null) {
        return Result.ok(file);
      }
      return Result.error(Exception('Media download returned null path.'));
    } catch (error) {
      return Result.error(Exception('Failed to load cached media: $error'));
    }
  }
}
```

## 3. Code Style and Engineering Standards

Maintaining clean, predictable, and maintainable code across multi-engineer teams requires strict adherence to static
analysis standards, structural naming rules, and unified error handling paradigms.

### 3.1 Code Style, Linter Enforcement and Naming Conventions

To maintain readability and prevent code smells, Mnemorium UI mandates strict static analysis and standardized
architectural naming rules.

#### Linter Rules and Static Analysis

Our project relies on `flutter_lints` to enforce idiomatic Dart code practices automatically. Static analysis checks run
continuously in local environments and during pull request validation in CI:

- **Immutable Data Models**: All domain and DTO models must be declared immutable using `final` fields and `@immutable`
  annotations (or generated via `freezed`), enforcing unidirectional data flow.
- **Widget Purity**: Widgets must contain zero business logic. Logic is restricted to simple conditional rendering (`if`
  checks for nullable fields), animation controllers, layout constraints based on screen sizes, and routing calls.
- **Explicit Type Annotations**: Method signatures across repositories, services, and ViewModels must explicitly declare
  return types (e.g., `Future<Result<User>>`) to prevent implicit `dynamic` types.

#### Architectural Naming Standard

Component files, classes, and directories must follow standard suffixes corresponding to their role:

| Architectural Component        | File Naming Convention              | Class Naming Convention                                            | Directory Location              |
| ------------------------------ | ----------------------------------- | ------------------------------------------------------------------ | ------------------------------- |
| Feature View                   | `<feature>_view.dart`               | `<Feature>View`                                                    | `lib/ui/<feature>/widgets/`     |
| Feature ViewModel              | `<feature>_view_model.dart`         | `<Feature>ViewModel`                                               | `lib/ui/<feature>/view_models/` |
| Domain Repository Contract     | `<entity>_repository.dart`          | `abstract class <Entity>Repository`                                | `lib/domain/repositories/`      |
| Data Repository Implementation | `<entity>_repository_<source>.dart` | `<Entity>Repository<Source>` (for example `Api`, `Local`, `Cache`) | `lib/data/repositories/`        |
| REST API Service               | `<entity>_api_service.dart`         | `<Entity>ApiService`                                               | `lib/data/services/`            |
| Generated DTO                  | `<schema>.dart` (generator)         | `<Schema>` (generator)                                             | `lib/data/model/api/`           |

### 3.2 Comprehensive Error Handling Strategy

A robust error handling strategy ensures that application failures, ranging from network dropouts to unhandled UI
exceptions, are handled gracefully without crashing the app or exposing raw stack traces to users.

```text
[ Uncaught Async Error ]   --> PlatformDispatcher.instance.onError --> Remote Logging / Crashlytics
[ UI Rendering Exception ] --> FlutterError.onError / ErrorWidget   --> Custom Error Screen
[ REST / Network Error ]   --> Data Layer (Exception -> Result.error) --> ViewModel (Command) --> UI Feedback
```

#### Layer 1: Global Framework and Uncaught Exception Handlers

Global error catchers are initialized in `main.dart` to intercept framework rendering bugs and unhandled asynchronous
failures:

1. **Flutter Framework Errors** (`FlutterError.onError`): Intercepts errors occurring during Flutter callbacks (build,
   layout, and paint phases). In development, it logs errors to console; in production, it routes exceptions to crash
   monitoring services.
2. **Build Phase Custom Fallback** (`ErrorWidget.builder`): Replaces the default red debug error screen with a branded,
   user-friendly error container if a widget fails to render.
3. **Platform Asynchronous Errors** (`PlatformDispatcher.instance.onError`): Catches asynchronous exceptions thrown
   outside Flutter's call stack (e.g., native plugin channel errors).

```dart
// main.dart Global Error Handling Initialization
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

void main() {
  // 1. Catch Flutter framework errors
  FlutterError.onError = (FlutterErrorDetails details) {
    FlutterError.presentError(details);
    if (kReleaseMode) {
      // Log to remote service
    }
  };

  // 2. Catch uncaught platform async errors
  PlatformDispatcher.instance.onError = (Object error, StackTrace stack) {
    // Send to remote crash reporting
    return true; // Handled
  };

  // 3. Custom rendering fallback widget
  ErrorWidget.builder = (FlutterErrorDetails errorDetails) {
    return const Scaffold(
      body: Center(
        child: Text('An unexpected error occurred. Please restart the app.'),
      ),
    );
  };

  runApp(const MyApp());
}
```

#### Layer 2: Functional Data Layer Error Handling

Services in `lib/data/services/` catch low-level HTTP and socket exceptions. Instead of rethrowing raw exceptions across
layer boundaries, repository implementations in `lib/data/repositories/` wrap outcomes into a functional `Result<T>`
sealed class:

```dart
// lib/utils/result.dart
sealed class Result<T> {
  const Result();

  factory Result.ok(T data) = Ok<T>;

  factory Result.error(Exception error) = Error<T>;
}

class Ok<T> extends Result<T> {
  final T value;

  const Ok(this.value);
}

class Error<T> extends Result<T> {
  final Exception error;

  const Error(this.error);
}
```

#### Layer 3: UI and ViewModel Error Propagation

ViewModels receive `Result<T>` outputs via `Command` objects. ViewModels map `Result.error` instances into state flags
(`errorMessage`, `isError`), allowing views (`widgets/`) to display actionable user feedback (such as `SnackBar`
notifications or retry controls):

```dart
// ViewModel Error Handling Pattern
Future<void> _fetchProfile() async {
  final result = await _repository.getUserProfile(userId);
  switch (result) {
    case Ok(value: final profile):
      _userProfile = profile;
      _errorMessage = null;
    case Error(error: final ex):
      _errorMessage = 'Unable to load profile. Please check your connection.';
  }
  notifyListeners();
}
```

## 4. Testing and Quality Assurance Strategy

Testing in Mnemorium UI is organized around a multi-layered verification strategy that ensures backend contract
compliance, ViewModel state correctness, cross-platform OS interaction safety, and OpenSpec requirement proof.

### 4.1 Backend Integration and Repository Contract Architecture

Integration testing ensures that our network services, DTO serializers, and repository implementations interact
seamlessly with backend contracts.

#### Service and DTO Testing Strategy

- **DTO Deserialization Integrity**: `test/data/model/api_test.dart` round-trips a representative HAL payload through
  the generated models, proving the library compiles, the `_links` key mapping holds and a null field is omitted. The
  service suite repeats the round-trip on live responses from the backend container (see §2).
- **Backend Container Integration**: Execute service-level integration tests against the released image pinned in
  `backend/contract.json` (`wpelletier/mnemorium:<version>`); `testcontainers_dart` starts the container and waits on
  `GET /health`. Verify header injection, HTTP status handling (200, 400, 401, 403, 500), timeout handling and HAL
  traversal against real responses; use `http.MockClient` only for failure modes the container cannot produce
  deterministically.
- **Contract Parity**: Ensure `testing/fakes/FakeUserRepository` matches the exact behavioral contract defined in
  `lib/domain/repositories/` so that ViewModel unit tests behave identically to real network-backed implementations.

### 4.2 Standardizing Test Execution: The Arrange-Act-Assert Pattern

All automated tests across unit, widget, and integration suites must adhere strictly to the Arrange-Act-Assert (AAA)
structural pattern. This pattern keeps tests readable, deterministic, and easily maintainable.

#### The AAA Lifecycle Standard

1. **Arrange**: Initialize system state, instantiate the component under test, configure stubbed outputs on fake
   repositories from `testing/fakes/`, and prepare input models.
2. **Act**: Execute the specific method, command, or user interaction under evaluation.
3. **Assert**: Verify expected state changes, check output streams, and validate `Result.ok` / `Result.error` states.

#### AAA ViewModel Test Template

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:mnemorium_ui/ui/profile/view_models/profile_view_model.dart';
import 'package:mnemorium_ui/utils/result.dart';
import 'package:testing/fakes/fake_user_repository.dart';

void main() {
  group('ProfileViewModel Tests', () {
    late FakeUserRepository fakeRepository;
    late ProfileViewModel viewModel;

    setUp(() {
      // Arrange (Suite Setup)
      fakeRepository = FakeUserRepository();
      viewModel = ProfileViewModel(userRepository: fakeRepository);
    });

    test('loadUserProfile updates state to success when repository succeeds', () async {
      // Arrange
      final expectedUser = FakeUserFixtures.sampleUser;
      fakeRepository.stubGetUserResult(Result.ok(expectedUser));

      // Act
      await viewModel.loadProfileCommand.execute();

      // Assert
      expect(viewModel.loadProfileCommand.running, false);
      expect(viewModel.userProfile, equals(expectedUser));
      expect(viewModel.errorMessage, isNull);
    });
  });
}
```

### 4.3 Cross-Platform End-to-End Strategy with Patrol

While unit and integration tests validate logic and API parsing, End-to-End (E2E) tests verify full application
workflows on actual desktop and mobile targets.

#### Target Client Matrix

We maintain explicit multi-platform E2E test execution across our three priority targets:

1. **Desktop Linux**: Native x86_64 GTK host application runner (`linux/`).
2. **Android**: ARM64 / x86_64 emulator and physical device runner (`android/`).
3. **Desktop Windows**: Native Win32 desktop application runner (`windows/`).

#### Why Patrol for Multi-Platform E2E Automation

Standard Flutter `integration_test` tools operate exclusively within the Flutter widget tree and cannot interact with
OS-level UI elements. We use Patrol to enable native platform automation across desktop and mobile:

- **Native OS Interactions**: Automate native file pickers, OS permission dialogs, system notifications, and desktop
  window events.
- **Advanced Selectors**: Access native UI controls using `$.native` alongside standard Flutter widget finders.
- **Cross-Platform Runner**: Execute consistent test scenarios across Linux, Windows, and Android.

#### Patrol E2E Test Code Example

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:patrol/patrol.dart';
import 'package:mnemorium_ui/main.dart' as app;

void main() {
  patrolTest(
    'Verify User Profile Sync and File Export Across Platforms',
    ($) async {
      // Act: Launch Application
      app.main();
      await $.pumpAndSettle();

      // Assert and Act: Authenticate and Navigate
      expect($(#loginButton), findsOneWidget);
      await $(#loginButton).tap();
      await $.pumpAndSettle();

      // Act: Trigger File Export Action
      await $(#exportDataButton).tap();

      // Native Platform Interaction (Handle OS File Dialog / Permission)
      if ($.platform.isAndroid) {
        await $.native.grantPermissionWhenInUse();
      } else if ($.platform.isLinux || $.platform.isWindows) {
        // Native desktop dialog interaction handled via Patrol native driver
        await $.native.tap(Selector(text: 'Save'));
      }

      // Assert: Confirm Success Toast
      await $.pumpAndSettle();
      expect($(#exportSuccessMessage), findsOneWidget);
    },
  );
}
```

### 4.4 Requirement Verification and Specification Proof via OpenSpec

To prove that our implementation and testing efforts fulfill project requirements, we integrate all test suites with our
OpenSpec framework (`openspec/`).

#### Traceability Architecture

Every functional requirement documented in `openspec/specs/` defines clear scenarios. We map spec scenarios directly to
test cases:

```text
openspec/specs/profile_sync.yaml
  +- Requirement: Profile Data Synchronization
       +- Scenario: Auto-sync generated DTOs with backend on startup
            |
            +--> DTO Test:   test/data/model/user_dto_test.dart
            +--> Unit Test:  test/ui/profile/view_models/profile_view_model_test.dart
            +--> E2E Test:   integration_test/profile_sync_e2e_test.dart (Patrol)
```

#### OpenSpec Verification Workflow

1. **Scenario Annotation**: Annotate test methods with their corresponding OpenSpec scenario tag (e.g.,
   `@spec:profile-sync-01`).
2. **Automated Verification** (`openspec-verify-change`): Run verification tooling during pull requests to ensure all
   defined scenarios pass before archiving changes (`openspec-archive-change`).

### 4.5 Code Coverage, Quality Tooling and Pipeline Integration

Code coverage provides diagnostic visibility into untested branch paths across our business and data layers.

#### Toolchain Execution Command

```bash
# 1. Run unit and widget test suite with coverage
flutter test --coverage

# 2. Filter out generated DTO models, asset files, and UI previews
lcov --remove coverage/lcov.info \
  'lib/data/model/api/*' \
  'lib/config/assets.dart' \
  'lib/ui/core/previews/*' \
  '*.g.dart' \
  '*.freezed.dart' \
  -o coverage/cleaned_lcov.info

# 3. Generate HTML Coverage Summary
genhtml coverage/cleaned_lcov.info -o coverage/html
```

#### Differential Layer Coverage Targets

| Architectural Layer     | Minimum Coverage Target | Primary Focus                                                   |
| ----------------------- | ----------------------- | --------------------------------------------------------------- |
| `lib/domain/`           | 90%                     | Pure business rules, domain entities, and repository contracts. |
| `lib/data/`             | 85%                     | Service wrappers, DTO mappers, and repository implementations.  |
| `lib/ui/*/view_models/` | 80%                     | State transitions, `Command` execution, and error handling.     |
| `lib/ui/*/widgets/`     | 50%                     | Key user interaction routes and custom widget behaviors.        |

## 5. Continuous Integration and Development Pipeline

Our GitHub Actions CI pipeline enforces static analysis, code generation checks, unit testing, and E2E verification on
every pull request.

```text
[ Backend release ]
  +- Attach openapi.json to the GitHub release
  +- Dispatch backend-contract-released to this repository
        |
        v
[ Contract sync workflow ]
  +- Verify the digest and version, pin backend/openapi.json
  +- Regenerate lib/data/model/api (models only)
  +- Open or update the rolling chore/sync-api-contract pull request
        |
[ Developer Local Loop ]
  +- 1. Pin or check the contract (./script/sync_api_contract.sh)
  +- 2. Run the integration suite (Testcontainers boots the pinned backend container)
  +- 3. Run unit and widget tests (flutter test)
  +- 4. Verify OpenSpec requirements (openspec-verify-change)
        |
        v
[ GitHub CI Pipeline ]
  +- Step 1: Contract Drift Check (script/sync_api_contract.sh check)
  +- Step 2: Static Analysis (flutter analyze)
  +- Step 3: Backend Container (wpelletier/mnemorium:<version> via testcontainers_dart)
  +- Step 4: Unit and Integration Suite (flutter test --coverage)
  +- Step 5: Coverage Threshold Verification (lcov)
  +- Step 6: Multi-Platform E2E Execution via Patrol
        +- Linux Host Runner (patrol test -t integration_test/ --target linux)
        +- Android Emulator (patrol test -t integration_test/ --target android)
        +- Windows Host Runner (patrol test -t integration_test/ --target windows)
```

## 6. Key Takeaways and Best Practices

- **Contract-First DTOs**: Pin the released document and generate models with the pinned `dart-dio` generator; keep the
  HAL-aware HTTP client hand-written. Integration tests boot the released backend container named by the same pin
  through Testcontainers.
- **Media Caching**: Integrate `media_cache_manager` in data layer services to manage temporary vs. permanent media
  assets across platforms.
- **Layered MVVM Architecture**: Maintain strict boundaries between `lib/domain/`, `lib/data/`, and `lib/ui/`.
- **Code Style and Error Handling**: Enforce linter rules (`flutter_lints`) and wrap data exceptions into `Result<T>`
  abstractions.
- **AAA Test Standard**: Enforce Arrange-Act-Assert structure across unit, widget, and integration tests.
- **Cross-Platform Patrol E2E**: Validate native dialogs and user journeys on Linux, Android, and Windows.
- **OpenSpec Traceability**: Verify requirements deterministically via `openspec-verify-change`.
