# Daily 25

A Flutter recreation of the supplied dating-app screen recording. It includes the animated Home recommendation deck, expanded profiles, compliments, messages, conversation, notifications, and Date Now flows.

## Run

```sh
flutter pub get
flutter run
```

Build the Android APK with:

```sh
flutter build apk --release
```

## Architecture

The project uses feature-first Clean Architecture with inward-only dependencies:

```text
presentation (widgets + Bloc)
             ↓
domain (entities + use cases + repository contracts)
             ↑
data (models + remote data source + repository implementation)
```

For Home, `HomeBloc` is split into `home_bloc.dart`, `home_event.dart`, and `home_state.dart`. It depends on `GetProfiles`, never on HTTP or a concrete repository. `GetProfiles` depends on the domain `HomeRepository` contract. `HomeRepositoryImpl` coordinates the request DTO, remote source, and DTO mapper, while `RandomUserRemoteDataSource` owns HTTP and response parsing. Dependencies are composed once in `dependency_injection/injection.dart` and injected into Bloc.

`HomeBloc` owns loading, failure, refresh, and deck-index state. The other recorded screens contain presentation-only mock data as required. Shared errors, constants, helpers, localization, services, use-case contracts, utilities, design tokens, and widgets live under `lib/core`. The complete maintained folder tree and placement rules are in `docs/architecture.md`.

Home calls only `https://randomuser.me/api/?results=20`. API names, ages, locations, IDs, and images are mapped into domain profiles. Missing dating-specific properties are enriched deterministically in `RandomUserRepository`, keeping that mock logic isolated for later backend replacement.

## Interactions

- Pull down on Home to refresh all recommendations.
- Drag a card left/right for NOPE/LIKE and deck promotion animations.
- Tap a card to open its expanded profile.
- Tap a rose to compose a compliment; **Try** opens selectable ideas.
- Use the bell, bottom navigation, message rows, and notification actions to navigate through all recorded flows.

## Verification

```sh
flutter analyze
flutter test
```

Visual references and the original recording remain in the repository root. See `docs/video_assumptions.md` for recording ambiguities.
