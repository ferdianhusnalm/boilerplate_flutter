# Flutter Clean Architecture Boilerplate

A production-ready Flutter monorepo boilerplate with **Clean Architecture**, **Modular packages**, and best-in-class DI, networking, and state management.

---

## 📐 Architecture Overview

```
flutter_boilerplate/
├── apps/
│   └── main_app/               # Flutter application entry point
│       ├── lib/
│       │   ├── main.dart        # Production entry
│       │   ├── main_dev.dart    # Development entry
│       │   └── src/
│       │       ├── app/         # App widget, theme injection
│       │       ├── di/          # App-level DI wiring
│       │       └── navigation/  # GoRouter config + route names
│       └── pubspec.yaml
│
└── packages/
    ├── core/                   # Shared infrastructure layer
    │   └── lib/src/
    │       ├── di/             # GetIt + injectable setup
    │       ├── network/        # Dio + interceptors + ApiClient
    │       ├── error/          # Failures + Exceptions
    │       ├── storage/        # SharedPreferences + SecureStorage
    │       └── utils/          # UseCase, Extensions, Logger, Typedefs
    │
    ├── shared_ui/              # Design system: theme, widgets
    │   └── lib/src/
    │       ├── theme/          # AppTheme, AppColors, AppTextStyles
    │       └── widgets/        # AppButton, AppLoading, Shimmer, etc.
    │
    ├── feature_auth/           # Auth feature module (self-contained)
    │   └── lib/src/
    │       ├── data/           # Models, DataSources, RepositoryImpl
    │       ├── domain/         # Entities, Repository interfaces, UseCases
    │       └── presentation/   # BLoC, Pages, Widgets
    │
    └── feature_home/           # Home feature module (self-contained)
        └── lib/src/
            ├── data/
            ├── domain/
            └── presentation/
```

---

## 🛠 Tech Stack

| Layer              | Library                                         | Purpose                              |
| ------------------ | ----------------------------------------------- | ------------------------------------ |
| **Networking**     | `dio` + `pretty_dio_logger`                     | HTTP client with logging             |
| **DI**             | `get_it` + `injectable` + `build_runner`        | Service locator + code-gen           |
| **State**          | `flutter_bloc`                                  | Predictable state management         |
| **Navigation**     | `go_router`                                     | Declarative routing with auth guards |
| **Serialization**  | `json_serializable`                             | Type-safe JSON models                |
| **Error handling** | `dartz` (Either)                                | Functional result types              |
| **Storage**        | `shared_preferences` + `flutter_secure_storage` | Local + secure storage               |
| **Monorepo**       | `melos`                                         | Multi-package workspace management   |
| **Testing**        | `mockito` + `bloc_test`                         | Mocking + BLoC testing               |

---

## 🚀 Getting Started

### Prerequisites

```bash
flutter --version   # >=3.22.0
dart --version      # >=3.3.0
```

### 1. Install Melos globally

```bash
dart pub global activate melos
```

### 2. Bootstrap the workspace

```bash
melos bootstrap
# or
make setup
```

### 3. Run code generation (build_runner)

```bash
make generate
# or
melos run generate
```

### 4. Run the app

```bash
# Development
make run:dev

# Production
make run:prod
```

---

## 🔄 Clean Architecture Layers

### Domain Layer (Pure Dart — no Flutter/external imports)

- **Entities** — Business objects (`UserEntity`, `PostEntity`)
- **Repository interfaces** — Abstract contracts
- **Use Cases** — Single-responsibility business logic

### Data Layer

- **Models** — JSON-serializable DTOs (`UserModel`, `PostModel`)
- **DataSources** — Remote API calls via `ApiClient`
- **Repository Implementations** — Map between models ↔ entities, handle exceptions → failures

### Presentation Layer

- **BLoC** — Events + States + Business logic orchestration
- **Pages** — Stateful/Stateless widgets, BlocConsumer/BlocBuilder
- **Widgets** — Reusable UI components per feature

---

## 🔌 Dependency Injection

We use `get_it` + `injectable`. Annotations handle most wiring automatically:

```dart
// Singleton (created once)
@lazySingleton
class ApiClient { ... }

// Factory (new instance each time)
@injectable
class HomeBloc { ... }

// Module for third-party types
@module
abstract class NetworkModule {
  @singleton
  Dio dio(...) { ... }
}
```

After adding a new injectable class, regenerate:

```bash
make generate
```

---

## 🌐 Networking

`ApiClient` wraps `Dio` with typed `Either<Failure, T>` results:

```dart
// In a DataSource
final result = await _apiClient.get<List<PostModel>>(
  '/posts',
  queryParameters: {'page': 1},
  fromJson: (json) => (json as List).map((e) => PostModel.fromJson(e)).toList(),
);

return result.fold(
  (failure) => throw ServerException(message: failure.message, statusCode: 500),
  (data) => data,
);
```

**Interceptors (in order):**

1. `ConnectivityInterceptor` — blocks request if offline
2. `AuthInterceptor` — injects Bearer token; handles 401 + token refresh
3. `ErrorInterceptor` — maps HTTP errors to typed exceptions
4. `PrettyDioLogger` — logs requests/responses in debug

---

## 🧪 Testing

```bash
# Run all tests
make test

# Run with coverage
make test:coverage

# Run tests for a specific package
cd packages/feature_auth && flutter test
```

Test structure mirrors source structure:

```
feature_auth/
└── test/
    ├── auth_bloc_test.dart         # BLoC unit tests
    └── auth_repository_test.dart   # Repository unit tests
```

---

## ➕ Adding a New Feature Module

### 1. Create the package scaffold

```bash
make new:feature
# Enter name: profile
```

### 2. Add the pubspec.yaml

Copy from `feature_home/pubspec.yaml`, update `name:` and paths.

### 3. Run `melos bootstrap`

```bash
melos bootstrap
```

### 4. Implement the Clean Architecture layers

```
feature_profile/lib/src/
├── domain/
│   ├── entities/profile_entity.dart
│   ├── repositories/profile_repository.dart
│   └── usecases/get_profile_use_case.dart
├── data/
│   ├── models/profile_model.dart
│   ├── datasources/profile_remote_data_source.dart
│   └── repositories/profile_repository_impl.dart
└── presentation/
    ├── bloc/profile_bloc.dart
    ├── pages/profile_page.dart
    └── widgets/...
```

### 5. Register in `main_app`

Add to `apps/main_app/pubspec.yaml`:

```yaml
feature_profile:
  path: ../../packages/feature_profile
```

Wire in `apps/main_app/lib/src/di/app_injection.dart`.

Add route in `apps/main_app/lib/src/navigation/app_router.dart`.

---

## 📋 Melos Commands

| Command                    | Description                        |
| -------------------------- | ---------------------------------- |
| `melos bootstrap`          | Install deps + link local packages |
| `melos run generate`       | Run build_runner in all packages   |
| `melos run generate:watch` | Watch mode code gen                |
| `melos run test`           | Run all tests                      |
| `melos run lint`           | Analyze all packages               |
| `melos run clean:all`      | Flutter clean all packages         |

---

## 🗂 Environment Configuration

Use `main.dart` vs `main_dev.dart` with different `Environment` flags:

```dart
// Production
await configureDependencies(environment: Environment.prod);

// Development
await configureDependencies(environment: Environment.dev);
```

Use `@dev` / `@prod` annotations on injectable classes for environment-specific implementations.

---

## 📁 Key Files Reference

| File                                               | Purpose                          |
| -------------------------------------------------- | -------------------------------- |
| `melos.yaml`                                       | Monorepo workspace configuration |
| `packages/core/lib/core.dart`                      | Core barrel export               |
| `packages/core/lib/src/di/injection.dart`          | GetIt setup                      |
| `packages/core/lib/src/network/api_client.dart`    | Typed HTTP client                |
| `packages/core/lib/src/error/failures.dart`        | Domain failure types             |
| `packages/core/lib/src/utils/use_case.dart`        | UseCase base classes             |
| `apps/main_app/lib/src/navigation/app_router.dart` | GoRouter config                  |
| `apps/main_app/lib/src/di/app_injection.dart`      | App-level DI wiring              |
| `Makefile`                                         | Shorthand commands               |
