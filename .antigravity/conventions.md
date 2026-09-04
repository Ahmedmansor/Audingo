# Audingo — Project Conventions

**Last updated:** 2026-09-01

---

## 1. Architecture

Clean Architecture with feature-based modules under `lib/modules/`. Each feature has three layers: `data/`, `domain/`, `presentation/`.

### Folder Tree

```
lib/
├── main.dart                  # Entry point
├── my_app.dart                # MaterialApp.router widget
├── adapters/                  # Platform services (SharedPrefs, image compression/crop)
├── app/
│   ├── navigation/            # go_router setup (AppRouter, routes, routes.g.dart)
│   ├── providers.dart         # Global BlocProviders / ChangeNotifierProviders
│   ├── settings/              # App-level settings config
│   └── theme/                 # ThemeData, AppColors, AppFonts, color_scheme.g.dart
├── common/
│   ├── arc_widgets/           # Reusable "architecture" widgets (see §8)
│   ├── data_provider.dart     # Simple in-memory key-value store (ChangeNotifier)
│   ├── loading_overlay.dart   # Full-screen loading overlay
│   ├── models/                # Shared models (BaseItemModel, FilterItemDto, etc.)
│   └── widgets/               # ← PRIMARY reusable widget library (see §8)
├── constants/                 # AppConstants (date format, WhatsApp URL, etc.)
├── core/
│   ├── config/                # AppConfig, EnvironmentConfig, env_dev/stage/prod, PlatformConfig
│   ├── constants/             # Core-level constants
│   ├── di/                    # get_it + injectable (di.dart, di.config.dart, register_module.dart)
│   ├── error_handler/         # Failure base class + concrete failures
│   ├── extension/             # Dart/Flutter extensions (bold_text, color_scheme, screen_sizes, etc.)
│   ├── feature/               # Device-level features (geolocation, device info)
│   ├── network/               # Dio-based networking (BaseRemoteService, NetworkConfig)
│   ├── supabase/              # SupabaseService, StorageService, ImageUploadService, PDFService
│   ├── tts/                   # Text-to-Speech service wrapper
│   ├── typedefs/              # Result, VoidResult, FetchedResult, JSON, BaseUsecase typedefs
│   ├── usecase/               # BaseUsecase<In, Out>, ResultUsecase<Out> abstract classes
│   └── utils/                 # Utility functions (border_log, optional_where, try_cast, pick_contact)
├── generated/                 # flutter_intl generated files (l10n.dart, intl/)
├── helpers/                   # Validators, path_provider helper
├── localization/              # Localization.dart (custom wrapper around flutter_intl)
├── modules/                   # Feature modules (see below)
├── resources/                 # Design tokens: Dimensions, Gaps, AppPaddings, AppRadius, ImagePaths, KeysManager
└── utils/                     # Low-level utils (border_log, optional_where, pick_contact_number, try_cast)
```

### Feature Module Structure (standard)

```
modules/<feature>/
├── data/
│   ├── models/        # DTOs (Freezed / json_serializable)
│   ├── remote/        # Remote datasource interface + impl (talks to Supabase)
│   ├── cache/         # Local cache (optional, e.g. listen module)
│   ├── failure/       # Feature-specific Failure subclasses (optional, e.g. listen module)
│   └── repository/    # Repository implementation (@Injectable(as: ...))
├── domain/
│   ├── entity/        # Domain entities (sometimes `entities/`)
│   ├── repository/    # Abstract repository interface
│   └── usecases/      # Usecase interface + impl pairs
└── presentation/
    ├── cubits/        # Cubit + State (Freezed) — sometimes `cubit/` (singular)
    ├── screens/       # Screen widgets
    └── widgets/       # Feature-specific widgets
```

### Current Feature Modules

| Module | Layers | Notes |
|---|---|---|
| `auth` | data / domain / presentation | Full clean arch, uses **AuthBloc (Events & States)** + Cubits, SharedPreferences caching, Supabase auth |
| `home` | data / domain / presentation | Full clean arch |
| `listen` | data / domain / presentation | Full clean arch, has `cache/` and `failure/` sub-layers |
| `quiz` | data / domain / presentation | Full clean arch |
| `settings` | data / domain / presentation | Full clean arch |
| `aj_hoge` | data / domain / presentation | Full clean arch |
| `bottom_nav_bar` | presentation only (assumed) | Layout/navigation shell |
| `splash` | presentation only | Splash screen with Auth state routing |
| `theme` | presentation only | Contains only `ThemeCubit` |
| `words_translation` | presentation only | **No data/domain layers** — presentation only with screens + widgets |

---

## 2. State Management

**Primary:** `flutter_bloc` (Cubit pattern for standard features; **Bloc with Events & States** for Auth feature).

### Naming Patterns

| Element | Pattern | Example |
|---|---|---|
| Bloc | `XxxBloc` | `AuthBloc` |
| Cubit | `XxxCubit` | `HomeCubit`, `ListenCubit`, `QuizCubit`, `ResetPasswordCubit`, `OnboardingCubit` |
| Event | `XxxEvent` (Freezed union) | `AuthEvent` |
| State | `XxxState` (Freezed union) | `AuthState`, `HomeState`, `ResetPasswordState`, `OnboardingState` |
| State variants | `XxxState.initial()`, `.loading()`, `.loaded(...)`, `.error(...)` | Standard across all modules |

- States and Events use **Freezed** sealed unions with `@freezed` annotation and `part '..._state.freezed.dart'`.
- Blocs and Cubits are annotated with `@injectable` for DI registration.
- Common state shape: `initial | loading | loaded/authenticated | error(message)`.


### Provider Wiring

Global cubits are registered in [`app/providers.dart`](file:///d:/Projects/audingo/lib/app/providers.dart) via `BlocProvider(create: (_) => getIt<XxxCubit>())`. Some cubits are also provided locally via route builders in [`routes.dart`](file:///d:/Projects/audingo/lib/app/navigation/routes.dart) (e.g. `FilteredContentCubit`).

---

## 3. Dependency Injection

**Library:** `get_it` + `injectable` (with code generation via `injectable_generator`).

### Registration

- **DI entry point:** [`core/di/di.dart`](file:///d:/Projects/audingo/lib/core/di/di.dart) — `configureDependencies()` initializes env → Supabase → `getIt`.
- **Generated config:** [`core/di/di.config.dart`](file:///d:/Projects/audingo/lib/core/di/di.config.dart) — auto-generated by `build_runner`.
- **Manual module:** [`core/di/register_module.dart`](file:///d:/Projects/audingo/lib/core/di/register_module.dart) — registers `SharedPreferences` (`@preResolve`), `AppConfig`, `NetworkConfig`, `SupabaseService`, `SupabaseClient`, `Supabase`, `TtsService`.

### Annotations Used

- `@injectable` on Cubits, Repositories, Datasources, Usecases
- `@Injectable(as: InterfaceType)` on implementations
- `@singleton`, `@lazySingleton` on services
- `@preResolve` for async singletons (SharedPreferences, TtsService)
- `@module` on `RegisterModule` for third-party/manual registrations

---

## 4. Error Handling

**Pattern:** `Either<Failure, T>` from the `dartz` package.

### Type Aliases (in [`core/typedefs/`](file:///d:/Projects/audingo/lib/core/typedefs))

```dart
typedef Result<T> = Future<Either<Failure, T>>;
typedef FetchedResult<T> = Either<Failure, T>;
typedef VoidResult = Future<Either<Failure, void>>;
```

### Failure Classes

**Base class:** [`Failure`](file:///d:/Projects/audingo/lib/core/error_handler/failure.dart) — implements `Exception`, has `message` field.

**Core failures** (in `core/error_handler/`):
- `UnknownFailure`
- `FailedToLoadData`
- `FailedToUploadData`
- `NoInternetConnection`
- `NoResultsFound`

**Feature-specific failures** (e.g. Listen module):
- [`ListenFailure`](file:///d:/Projects/audingo/lib/modules/listen/data/failure/listen_failure.dart) — extends `Failure`, uses Freezed sealed union with localized messages.

### Error Flow

Datasource → catches exceptions → returns `Left(Failure(...))` → Repository maps DTOs → Cubit folds result → emits `State.error(message:)`.

---

## 5. Networking / Backend (Supabase)

**Library:** `supabase_flutter` (v2.9.1)

### Service Layer

- [`SupabaseService`](file:///d:/Projects/audingo/lib/core/supabase/supabase_service.dart) — singleton wrapper, handles initialization with retry logic (2 retries), exposes `SupabaseClient`.
- [`StorageService`](file:///d:/Projects/audingo/lib/core/supabase/storage_service.dart) / `StorageServiceImpl` — Supabase Storage wrapper.
- [`ImageUploadService`](file:///d:/Projects/audingo/lib/core/supabase/image_upload_service.dart) — image upload to Supabase Storage.
- [`PdfService`](file:///d:/Projects/audingo/lib/core/supabase/pdf_service.dart) — PDF handling via Supabase Storage.
- [`SupabaseStoragePaths`](file:///d:/Projects/audingo/lib/core/supabase/supabase_storage_paths.dart) — centralized storage bucket/path constants.

### Datasource Pattern

Each feature has a remote datasource interface + implementation:
- Interface: `abstract class XxxRemoteDataSource` with `Result<T>` return types
- Implementation: `@Injectable(as: XxxRemoteDataSource)`, receives `SupabaseClient` via DI, queries Supabase directly using `.from('table').select(...)`

### Dio

A Dio-based networking layer exists in `core/network/` (`BaseRemoteService`, `NetworkConfig`) but the primary data access is through the Supabase client directly. Dio is likely used for non-Supabase HTTP calls.

---

## 6. Routing / Navigation

**Library:** `go_router` (v15.1.2) + `go_router_builder` (code generation).

### Setup

- [`AppRouter`](file:///d:/Projects/audingo/lib/app/navigation/app_router.dart) — static `GoRouter` instance, initial route: `/` (Splash).
- [`routes.dart`](file:///d:/Projects/audingo/lib/app/navigation/routes.dart) — type-safe routes using `@TypedGoRoute<XxxRoute>` annotations.
- [`routes.g.dart`](file:///d:/Projects/audingo/lib/app/navigation/routes.g.dart) — generated file.

### Adding a New Route

1. Create a `class XxxRoute extends GoRouteData` in `routes.dart`.
2. Annotate with `@TypedGoRoute<XxxRoute>(path: '/xxx', name: 'xxx_screen')`.
3. Override `build()` to return the screen widget.
4. Pass data via `$extra` (complex objects) or path/query params (simple values).
5. Run `dart run build_runner build` to regenerate `routes.g.dart`.

---

## 7. Localization / RTL

**Library:** `flutter_intl` (via `intl` package) — configured in `pubspec.yaml` under `flutter_intl:`.

### Setup

- **ARB files:** `assets/locale/intl_en.arb` (English), `assets/locale/intl_ar.arb` (Arabic).
- **Generated class:** `LocaleKeys` in `lib/generated/l10n.dart`.
- **Custom wrapper:** [`Localization`](file:///d:/Projects/audingo/lib/localization/localization.dart) — static class managing locale switching, delegates, system locale detection.

### Usage Pattern

- Access strings: `Localization.keys.someKey`
- Change locale: `Localization.changeLocale('ar')` or `Localization.changeLocale('en')`
- RTL is handled implicitly by Flutter's `Directionality` widget when locale is `ar`.
- The app uses `ValueListenableBuilder<Locale>` at the root to reactively rebuild on locale changes.

### ⚠️ Golden Rule: Zero Hardcoded Text (Strict)
- **NEVER hardcode static text strings directly in screens or widgets.**
- Always declare the key in both `assets/locale/intl_en.arb` and `assets/locale/intl_ar.arb`.
- Run `dart run intl_utils:generate` to regenerate `lib/generated/l10n.dart`.
- Access strings strictly through `Localization.keys.<keyName>`.


---

## 8. Theming / Design System

### Colors

[`AppColors`](file:///d:/Projects/audingo/lib/app/theme/app_colors.dart) — abstract class with static `const Color` fields. Organized into:
- Primary palette (orange-based)
- Palette variations (darkGrey, offWhiteLightGrey, mutedRedRose, mutedPurpleLavender + lighter/darker variants)
- Gray scale
- Light theme colors, Dark theme colors
- Accent/Error/Success colors
- Text, border, divider, navigation colors

### Fonts

[`AppFonts`](file:///d:/Projects/audingo/lib/app/theme/app_fonts.dart) — `Inter` (primary), `DaggerSquare` (display).

### Theme Configuration

[`theme.dart`](file:///d:/Projects/audingo/lib/app/theme/theme.dart) — defines `lightTheme(context)` and `darkTheme(context)` functions. Uses `ColorScheme.fromSeed()` for dark theme. Also provides `textFieldDecoration`, `textFieldDecorationDark`, `containerBoxDecoration`, `progressIndicator`.

### Spacing / Dimensions

- [`Dimensions`](file:///d:/Projects/audingo/lib/resources/dimensions.dart) — `double` constants (dp0 through dp140).
- [`Gaps`](file:///d:/Projects/audingo/lib/resources/gaps.dart) — pre-built `Gap` widgets using `Dimensions`.
- [`AppPaddings`](file:///d:/Projects/audingo/lib/resources/app_paddings.dart) — standard EdgeInsets.
- [`AppRadius`](file:///d:/Projects/audingo/lib/resources/app_radius.dart) — BorderRadius constants.
- [`AppBorders`](file:///d:/Projects/audingo/lib/resources/app_borders.dart) — Border constants.

### Dark Mode

Managed by [`ThemeCubit`](file:///d:/Projects/audingo/lib/modules/theme/presentation/cubit/) in the `theme` module. `MyApp` listens to `ThemeState.isDarkMode` and switches between `lightTheme` and `darkTheme`.

### Reusable Shared Widgets (`lib/common/widgets/`)

**Always check here before creating a new widget.**

| Category | Widgets |
|---|---|
| **Buttons** | `AppTextButton`, `CircularBackButton`, `CircularCloseButton`, `CircularIconButton`, `CustomGeneralButton`, `OtpResendButton`, `SkipButton`, `SubmitButton` |
| **Fields** | `AppInputField`, `PasswordInput`, `SearchTextFieldWidget` |
| **Loading** | `LoadingAnimation`, `LoadingIndicator` |
| **Error** | `ErrorDialog` (Freezed) |
| **Image** | `FadeInShimmerImageWidget`, `ProfilePlaceHolder` |
| **Components** | `BlurredBackground`, `ScreenAppBar`, `TitleOfTheField`, `WhatsAppCard` |
| **Bottom Sheets** | (subfolder exists) |
| **Root-level** | `CustomRadioListTile`, `DividerLine`, `LoadingIndicatorWidget`, `SvgAsset`, `VerificationCodeInput` |

### Arc Widgets (`lib/common/arc_widgets/`)

More complex reusable widgets: `AppCheckbox`, `AppDropDown`, `AppFlagImage`, `AppFromToCalendar`, `AppLoadMoreWidget`, `AppLoadingImage`, `AppRadioTiles`, `AppScaffold/`, `AppToast`, `BottomSheet`, `FileViewer`, `NotFound`, `PageIndex`, `Pin/`, `SearchList/`, `Toasts`, `VerificationCodeInput`.

---

## 9. Testing Conventions

**No test directory exists.** No tests are currently written.

Testing packages in `dev_dependencies`: `flutter_test` (SDK default), `analyzer`.

---

## 10. Environment & Secrets

### Environment System

- **Flavor-based:** `AppFlavor` enum (`dev`, `stage`, `prod`) determined at runtime via `MethodChannel('app.channel.shared.data')`.
- **Abstract config:** [`EnvironmentConfig`](file:///d:/Projects/audingo/lib/core/config/environment_config.dart) — defines `supabaseUrl`, `supabaseAnonKey`, `enableLogging`, `connectTimeout`, `receiveTimeout`, `appCastUrl`, `supabaseStorageUrl`.
- **Concrete configs:** `EnvironmentDev`, `EnvironmentStage`, `EnvironmentProd`.
- **App config facade:** [`AppConfig`](file:///d:/Projects/audingo/lib/core/config/app_config.dart) — wraps `EnvironmentConfig`.

### Secrets Handling

⚠️ **Supabase URL and anon key are HARDCODED** in `environment_dev.dart` and `environment_prod.dart`. The `.env` file exists but is empty. No `flutter_dotenv` or `--dart-define` mechanism is currently in use.

---

## 11. Naming Conventions

| Element | Convention | Example |
|---|---|---|
| Files | `snake_case.dart` | `home_cubit.dart`, `education_repository_impl.dart` |
| Classes | `PascalCase` | `HomeCubit`, `EducationRepositoryImpl` |
| Interfaces | `PascalCase` (no `I` prefix) | `EducationRepository`, `EducationRemoteDataSource` |
| Implementations | `XxxImpl` suffix | `EducationRepositoryImpl`, `EducationRemoteDataSourceImpl` |
| Usecases | `XxxUsecase` / `XxxUsecaseImpl` | `GetEducationItemsUsecase` / `GetEducationItemsUsecaseImpl` |
| DTOs | `XxxDto` | `EducationItemDto`, `VocabularyWordDto` |
| Entities | `Xxx` (no suffix) | `EducationItem` |
| State files | `xxx_state.dart` + `xxx_state.freezed.dart` | `home_state.dart` |
| Generated | `*.g.dart`, `*.freezed.dart` | `routes.g.dart`, `home_state.freezed.dart` |
| Constants | `camelCase` statics in abstract/const classes | `Dimensions.dp16`, `Gaps.dp8` |

---

## 12. Packages in Use

### Dependencies

| Package | Usage in Audingo |
|---|---|
| `flutter_bloc` / `bloc` | State management (Cubit pattern) across all features |
| `get_it` + `injectable` | Dependency injection container + annotation-driven registration |
| `supabase_flutter` | Backend: database queries, auth, storage |
| `go_router` | Declarative routing with type-safe code generation |
| `dartz` | `Either` type for Result pattern (error handling) |
| `freezed_annotation` / `freezed` | Immutable data classes & sealed unions for states/models |
| `json_annotation` / `json_serializable` | JSON serialization for DTOs |
| `provider` | Used alongside BLoC for `ChangeNotifierProvider` (DataProvider) |
| `intl` / `flutter_localizations` | i18n — ARB-based localization (en/ar) |
| `dio` + `dio_cache_interceptor` | HTTP client (non-Supabase networking) |
| `equatable` | Value equality for `Failure` class |
| `cached_network_image` | Cached image loading from network URLs |
| `flutter_svg` | SVG icon/asset rendering |
| `gap` | Spacing widget (`Gap`) used via `Gaps` class |
| `shared_preferences` | Local key-value storage |
| `path_provider` | File system path access |
| `fimber` | Logging framework (tree-based, like Timber for Android) |
| `audioplayers` | Audio playback for listening features |
| `flutter_tts` | Text-to-speech for pronunciation |
| `connectivity_plus` | Network connectivity monitoring |
| `shimmer` | Shimmer loading effect |
| `lottie` + `dotlottie_loader` | Lottie animations |
| `flutter_animate` | Declarative animations |
| `image_picker` + `image_cropper` + `flutter_image_compress` | Image selection, cropping, and compression |
| `file_picker` | General file picking |
| `pin_code_fields` | OTP/PIN code input UI |
| `flutter_dotenv` | Loads environment variables from `.env` |
| `sms_autofill` | SMS auto-fill for OTP |
| `table_calendar` | Calendar widget |
| `qr_flutter` | QR code generation |
| `auto_size_text` | Auto-sizing text widget |
| `url_launcher` | Launch URLs/deep links |
| `app_links` | Deep link handling |
| `one_context` | Global context access (for navigator key) |
| `adaptive_theme` | Theme mode persistence (light/dark) |
| `showcaseview` | Onboarding/feature showcase overlays |
| `styled_text` | Rich text with markup |
| `fluttertoast` | Toast messages |
| `loading_indicator` | Loading spinner widget |
| `dotted_border` | Dotted border decoration |
| `vibration` | Device vibration feedback |
| `fuzzywuzzy` | Fuzzy string matching |
| `remove_diacritic` | Arabic diacritic removal for search |
| `scrollable_positioned_list` | Scrollable list with programmatic position control |
| `flutter_awesome_bottom_sheet` | Bottom sheet UI |
| `flutter_stepindicator` | Step indicator UI for multi-step flows |
| `translator` | Translation service |
| `http` + `http_parser` | Basic HTTP requests |
| `crypto` | Cryptographic operations |
| `syncfusion_flutter_pdfviewer` | PDF viewing |
| `package_info_plus` | App version/package info |
| `geolocator` | GPS/location services |
| `device_preview` | Device preview for development |

### Dev Dependencies

| Package | Usage |
|---|---|
| `test` | Unit testing library |
| `build_runner` | Code generation runner |
| `injectable_generator` | DI code gen |
| `freezed` | Data class code gen |
| `go_router_builder` | Type-safe route code gen |
| `json_serializable` | JSON code gen |
| `flutter_launcher_icons` | App icon generation |
| `flutter_lints` | Lint rules |
| `rename` | Package rename utility |
| `analyzer` | Static analysis |

---

## 13. Known Inconsistencies / Tech Debt

### ⚠️ Inconsistent `entity` folder naming

- `home` module uses `entity/` (singular)
- `quiz` module uses `entities/` (plural)
- `listen` module uses `models/` in `domain/` (inconsistent name for domain entities)

### ⚠️ Inconsistent cubit folder naming

- Most modules use `cubits/` (plural) — `home`, `listen`, `quiz`, `aj_hoge`
- `theme` and `settings` use `cubit/` (singular)

### ⚠️ Modules without full architecture

- `words_translation` — only has `presentation/`, no `data/` or `domain/` layers.
- `theme` — only has `presentation/cubit/`, no data or domain layers.
- `bottom_nav_bar` — likely presentation-only.
- `splash` — likely presentation-only.

These may be intentional for simple UI-only modules but should be noted.

### ⚠️ Duplicate `utils/` folders

Both `lib/utils/` and `lib/core/utils/` exist with overlapping utility functions. `lib/utils/` has: `border_log.dart`, `optional_where.dart`, `pick_contact_number.dart`, `try_cast.dart`.

### ⚠️ Prod environment points to same Supabase as Dev

In `.env`, the `PROD_` keys can be configured separately from `SUPABASE_` (dev) when a production project is provisioned.

---

## 14. Remediation Actions (Completed on 2026-09-01)

- [x] **Secrets moved to `.env` & `flutter_dotenv`:** Loaded in `EnvironmentFactory.initialize()`, read dynamically by `EnvironmentDev`, `EnvironmentProd`, and `EnvironmentStage`. `.env` added to `.gitignore`, `.env.example` created for team reference.
- [x] **Unification of `Result<T>` and `VoidResult`:** Deprecated `core/typedefs/base_usecase.dart` removed, all imports redirected to [`core/typedefs/result.dart`](file:///d:/Projects/audingo/lib/core/typedefs/result.dart), and re-exported via [`core/typedefs/typedefs.dart`](file:///d:/Projects/audingo/lib/core/typedefs/typedefs.dart).
- [x] **Dependency cleanup:** `test` package moved from `dependencies` to `dev_dependencies`.

