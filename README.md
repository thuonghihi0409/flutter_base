Demo app


## 📋 Mục lục

- [Yêu cầu hệ thống](#yêu-cầu-hệ-thống)
- [Cài đặt](#cài-đặt)
- [Cấu trúc dự án](#cấu-trúc-dự-án)
- [Build ứng dụng](#build-ứng-dụng)
- [Sử dụng Assets (Hình ảnh)](#sử-dụng-assets-hình-ảnh)
- [Đa ngôn ngữ (Localization)](#đa-ngôn-ngữ-localization)
- [Kiến trúc dự án](#kiến-trúc-dự-án)

## 🔧 Yêu cầu hệ thống

### Phiên bản Flutter & Dart

- **Flutter SDK**: 3.35.7
- **Dart SDK**: >=3.9.0 <4.0.0

Kiểm tra phiên bản Flutter hiện tại:

```bash
flutter --version
```

### Yêu cầu khác

- Android Studio / VS Code với Flutter extension
- Android SDK (cho Android development)
- Xcode (cho iOS development - macOS only)
- Git

## 🚀 Cài đặt

1. **Clone repository**

```bash
git clone <repository-url>
cd demo-mobile-app
```

2. **Cài đặt dependencies**

```bash
flutter pub get
```

3. **Generate assets và localization**

```bash
# Generate assets (images, fonts)
flutter pub run build_runner build --delete-conflicting-outputs

# Hoặc sử dụng Makefile
make generate-assets

# Generate localization files
flutter gen-l10n
```

4. **Chạy ứng dụng**

```bash
flutter run
```

## 🏗️ Cấu trúc dự án

```
lib/
├── app.dart                    # Entry point của ứng dụng
├── main.dart                   # Main function
├── core/                       # Core functionality
│   ├── config/                 # App configuration
│   ├── di/                     # Dependency injection
│   ├── error/                  # Error handling
│   ├── providers/              # Global providers
│   ├── routing/                # Navigation/routing
│   ├── services/               # Core services
│   ├── style/                  # App styles (colors, typography)
│   └── theme/                  # App theme
├── features/                   # Feature modules (Clean Architecture)
│   ├── auth/                   # Authentication
│   ├── home/                   # Home screen
│   ├── profile/                # User profile
│   ├── voucher/                # Voucher management
│   ├── farming/                # Farming feature
│   ├── kyc/                    # KYC verification
│   └── ...                     # Other features
│       ├── data/               # Data layer
│       │   ├── datasources/    # Remote/Local data sources
│       │   ├── models/         # Data models
│       │   └── repositories/   # Repository implementations
│       ├── domain/             # Domain layer
│       │   ├── entities/       # Business entities
│       │   ├── repositories/   # Repository interfaces
│       │   └── usecases/       # Business use cases
│       └── presentation/       # Presentation layer
│           ├── bloc/           # State management (BLoC)
│           ├── screens/       # UI screens
│           └── widgets/       # Feature-specific widgets
├── widgets/                    # Shared/reusable widgets
├── utils/                      # Utility functions
├── generated/                  # Generated files (assets, fonts)
└── l10n/                       # Localization files
```

## 📦 Build ứng dụng

### Build cho Android

**Debug build:**

```bash
flutter build apk --debug
```

**Release build:**

```bash
# Universal APK (chứa tất cả ABI)
flutter build apk --release

# Split APK (tách theo từng ABI để giảm kích thước)
flutter build apk --release --split-per-abi
```

**Kết quả build:**

- Universal APK: `build/app/outputs/flutter-apk/app-release.apk`
- Split APK:
  - `build/app/outputs/flutter-apk/app-armeabi-v7a-release.apk` (ARM 32-bit)
  - `build/app/outputs/flutter-apk/app-arm64-v8a-release.apk` (ARM 64-bit)
  - `build/app/outputs/flutter-apk/app-x86_64-release.apk` (x86 64-bit)

### Build cho iOS

```bash
flutter build ios --release
```

### Build App Bundle (cho Google Play Store)

```bash
flutter build appbundle --release
```

### Các lệnh build khác

```bash
# Clean build
flutter clean
flutter pub get

# Build với custom version
flutter build apk --release --build-name=1.0.0 --build-number=1
```

## 🖼️ Sử dụng Assets (Hình ảnh)

### Thêm hình ảnh mới

1. **Thêm file vào thư mục assets**

```bash
# Cho PNG images
assets/images/png/your-image.png

# Cho SVG images
assets/images/svg/your-image.svg

# Cho bank logos (PNG)
assets/images/png/banks/bank-logo.png
```

2. **Generate assets**

```bash
# Sử dụng Makefile
make generate-assets

# Hoặc build_runner
flutter pub run build_runner build --delete-conflicting-outputs
```

3. **Sử dụng trong code**

```dart
import 'package:demo/generated/assets.gen.dart';

// Sử dụng SVG
SvgPicture.asset(
  Assets.images.svg.person,
  width: 24,
  height: 24,
)

// Sử dụng PNG
Image.asset(
  Assets.images.png.bankLogo,
  width: 100,
  height: 100,
)

// Sử dụng bank logo
Image.asset(
  Assets.images.png.banks.vietcombank,
  width: 48,
  height: 48,
)
```

### Cấu trúc Assets

Assets được tổ chức trong `assets/` folder:

```
assets/
├── images/
│   ├── png/           # PNG images
│   │   └── banks/     # Bank logos
│   └── svg/           # SVG images
├── fonts/            # Custom fonts (Manrope family)
└── appicons/         # App icons
```

Generated assets nằm tại `lib/generated/assets.gen.dart`.

## 🌍 Đa ngôn ngữ (Localization)

Dự án hỗ trợ đa ngôn ngữ sử dụng ARB (Application Resource Bundle) files.

### Thêm/chỉnh sửa text đa ngôn ngữ

1. **Thêm key vào file ARB**

   `lib/l10n/app_en.arb` (English):

```json
{
  "newTextKey": "English text here",
  "@newTextKey": {
    "description": "Description for translators"
  }
}
```

`lib/l10n/app_vi.arb` (Vietnamese):

```json
{
  "newTextKey": "Văn bản tiếng Việt ở đây"
}
```

2. **Generate localization files**

```bash
flutter gen-l10n
```

3. **Sử dụng trong code**

```dart
import 'package:demo/l10n/app_localizations.dart';

// Trong Widget có BuildContext
Text(AppLocalizations.of(context)!.newTextKey)

// Với parameters (nếu có)
Text(AppLocalizations.of(context)!.welcomeMessage('John'))

// Trong bloc hoặc class không có context
// Cần truyền context hoặc AppLocalizations instance
final localizations = AppLocalizations.of(context)!;
```

### Các ngôn ngữ được hỗ trợ

- **English (en)**: `lib/l10n/app_en.arb`
- **Vietnamese (vi)**: `lib/l10n/app_vi.arb`

### Cấu hình localization

File cấu hình: `l10n.yaml`

```yaml
arb-dir: lib/l10n
template-arb-file: app_en.arb
output-localization-file: app_localizations.dart
output-class: AppLocalizations
```

## 🏛️ Kiến trúc dự án

Dự án sử dụng **Clean Architecture** với **BLoC pattern** cho state management.

### Layers

#### 1. **Presentation Layer** (`features/*/presentation/`)

- **Responsibility**: UI, user interaction, state management
- **Components**:
  - `screens/`: Màn hình chính
  - `widgets/`: Widgets đặc thù của feature
  - `bloc/`: State management (BLoC pattern)

**Example:**

```dart
// Bloc
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUsecase loginUsecase;

  AuthBloc({required this.loginUsecase}) : super(AuthInitial()) {
    on<LoginRequested>(_onLoginRequested);
  }
}

// Screen
class LoginScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<AuthBloc>(),
      child: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, state) {
          // UI implementation
        },
      ),
    );
  }
}
```

#### 2. **Domain Layer** (`features/*/domain/`)

- **Responsibility**: Business logic, entities, use cases
- **Components**:
  - `entities/`: Business entities (pure Dart classes)
  - `repositories/`: Repository interfaces
  - `usecases/`: Business use cases

**Example:**

```dart
// Entity
class UserEntity {
  final String id;
  final String email;
  final String name;

  UserEntity({required this.id, required this.email, required this.name});
}

// Usecase
class LoginUsecase {
  final AuthRepository repository;

  LoginUsecase(this.repository);

  Future<Either<Failure, UserEntity>> call(LoginParams params) async {
    return await repository.login(params.email, params.password);
  }
}
```

#### 3. **Data Layer** (`features/*/data/`)

- **Responsibility**: Data sources, API calls, caching
- **Components**:
  - `datasources/`: Remote/Local data sources
  - `models/`: Data models (JSON serializable)
  - `repositories/`: Repository implementations

**Example:**

```dart
// Repository Implementation
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, UserEntity>> login(String email, String password) async {
    try {
      final response = await remoteDataSource.login(email, password);
      return Right(response.toEntity());
    } on ServerException {
      return Left(ServerFailure('Server error'));
    }
  }
}
```

### Dependency Flow

```
Presentation → Domain ← Data
     ↓            ↑
   BLoC      Usecases
```

- **Presentation** phụ thuộc vào **Domain**
- **Data** phụ thuộc vào **Domain**
- **Domain** không phụ thuộc vào bất kỳ layer nào

### State Management

Sử dụng **BLoC (Business Logic Component)** pattern:

- `flutter_bloc`: State management
- `hydrated_bloc`: Persistent state (optional)

**Example:**

```dart
// Event
abstract class AuthEvent {}
class LoginRequested extends AuthEvent {
  final String email;
  final String password;
  LoginRequested(this.email, this.password);
}

// State
abstract class AuthState {}
class AuthInitial extends AuthState {}
class AuthLoading extends AuthState {}
class AuthSuccess extends AuthState {
  final UserEntity user;
  AuthSuccess(this.user);
}
class AuthFailure extends AuthState {
  final String message;
  AuthFailure(this.message);
}
```

### Dependency Injection

Sử dụng **GetIt** (`get_it` package) trong `lib/core/di/service_locator.dart`:

```dart
final sl = GetIt.instance;

Future<void> init() async {
  // Services
  sl.registerLazySingleton(() => HttpService());

  // Repositories
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(remoteDataSource: sl()),
  );

  // Usecases
  sl.registerLazySingleton(() => LoginUsecase(sl()));

  // Blocs
  sl.registerFactory(() => AuthBloc(loginUsecase: sl()));
}
```

### Routing

Sử dụng **GoRouter** (`go_router` package):

- Configuration: `lib/core/routing/app_router.dart`
- Named routes với type-safe navigation

## 📝 Lưu ý quan trọng

1. **Assets**: Luôn chạy `flutter packages pub run build_runner build --delete-conflicting-outputs` sau khi thêm images mới
2. **Localization**: Chạy `flutter gen-l10n` sau khi thêm/sửa ARB files
3. **Build**: Release builds cần signing config để upload lên store
4. **Architecture**: Tuân thủ Clean Architecture, không tạo dependencies ngược
5. **State Management**: Sử dụng BLoC pattern, tránh setState trong widgets phức tạp

## 🛠️ Các lệnh hữu ích

```bash
# Install dependencies
flutter pub get

# Generate assets
flutter pub run build_runner build --delete-conflicting-outputs

# Generate localization
flutter gen-l10n

# Clean và rebuild
flutter clean && flutter pub get

# Analyze code
dart analyze

# Format code
dart format .

# Run tests
flutter test
```

## 📚 Tài liệu tham khảo

- [Flutter Documentation](https://flutter.dev/docs)
- [BLoC Pattern](https://bloclibrary.dev/)
- [Clean Architecture](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)
- [GoRouter](https://pub.dev/packages/go_router)
- [Flutter Localization](https://flutter.dev/docs/development/accessibility-and-localization/internationalization)

## 👥 Đóng góp

Khi thêm feature mới:

1. Tạo feature module theo Clean Architecture
2. Implement đầy đủ 3 layers (Presentation, Domain, Data)
3. Thêm tests nếu có thể
4. Update documentation nếu cần

## 📄 License

[Your License Here]
