# Daily 25 architecture

## Project tree

```text
lib/
├── app/
│   ├── app.dart
│   ├── shell/
│   └── theme/
├── core/
│   ├── constants/          API and application constants
│   ├── error/              typed infrastructure exceptions
│   ├── helpers/            deterministic mock-field generation
│   ├── localization/       intl-backed application strings
│   ├── services/           shared API client
│   ├── usecase/            generic use-case contract
│   ├── utilities/          framework-independent extensions
│   └── widgets/            cross-feature UI components
├── dependency_injection/
│   └── injection.dart      application composition root
├── routes/
│   └── app_routes.dart     route names and route factory
├── features/
│   ├── home/
│   │   ├── data/
│   │   │   ├── datasources/
│   │   │   ├── mappers/
│   │   │   ├── models/
│   │   │   │   ├── request/
│   │   │   │   └── response/
│   │   │   └── repositories/
│   │   ├── domain/
│   │   │   ├── entities (profile.dart)
│   │   │   ├── repositories/
│   │   │   └── usecases/
│   │   └── presentation/
│   │       ├── bloc/
│   │       │   ├── home_bloc.dart
│   │       │   ├── home_event.dart
│   │       │   └── home_state.dart
│   │       ├── views/
│   │       └── widgets/
│   ├── profile/
│   ├── compliments/
│   ├── messages/
│   ├── conversation/
│   ├── notifications/
│   ├── date_now/
│   └── shared/
└── main.dart
```

UI-only features intentionally do not contain empty Data and Domain folders. They currently have no API, persistence, or business rules. Creating empty architectural layers would add ceremony without boundaries. Each can adopt the same Home feature structure when real data is introduced.

## Dependency rule

```text
Presentation (View + Bloc)
              |
              v
Domain (Entity + Use Case + Repository Contract)
              ^
              |
Data (Request/Response DTO + Mapper + Data Source + Repository Impl)
```

Domain imports neither Flutter, Bloc, HTTP, nor Data. The concrete dependency graph is assembled only in `dependency_injection/injection.dart`.

## Home request flow

1. `HomeScreen` dispatches `HomeRequested` or `HomeRefreshed`.
2. `HomeBloc` emits loading/refreshing and invokes `GetProfiles`.
3. `GetProfiles` calls the abstract `HomeRepository`.
4. `HomeRepositoryImpl` creates the request DTO and calls `HomeRemoteDataSource`.
5. The remote data source uses `ApiClient`, validates HTTP, and parses `RandomUserResponse`.
6. `RandomUserDtoMapper` converts each response DTO into a domain `Profile` and delegates missing dating fields to `ProfileMockHelper`.
7. The repository converts infrastructure exceptions into typed `Failure` values inside `Result<List<Profile>>`.
8. Bloc emits mutually exclusive sealed states: `HomeInitial`, `HomeLoading`, `HomeLoaded`, `HomeRefreshing`, or `HomeFailure`.
9. The unchanged UI renders the state. Refreshing retains the existing deck until replacement data arrives.

## Widget placement rule

- Used by multiple features: `core/widgets`.
- Used only within Home: `features/home/presentation/widgets`.
- Tightly coupled to one screen and its animation lifecycle: private widget beside that view.

`AppNetworkImage` centralizes high-quality filtering, loading transitions, error fallback, and gapless image replacement. Random User's `picture.large` is still the highest-resolution photo exposed by the required API, so interpolation can be improved but cannot recreate source detail absent from the response.

The collapsing profile image/header is isolated in `features/profile/presentation/widgets/profile_header.dart`; Home loading/error states and the shared Home top bar are also feature-local widgets. This keeps behavior-sensitive animation and state rendering out of the main screen body.
