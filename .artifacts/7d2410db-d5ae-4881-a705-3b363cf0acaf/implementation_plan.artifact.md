# Refactor Monolithic main.dart into Modular Screens

Clean up the codebase by separating `HomeScreen` and `RecipeScreen` into their respective files in the `screens` directory (`lib/screens/home_screen.dart` and `lib/screens/recipe_screen.dart`), leaving only `main()` and `MyApp` in `lib/main.dart`.

## User Review Required

> [!IMPORTANT]
> This is a pure structural refactoring task. No business logic, styling, or functionality will be changed.

## Proposed Changes

### Component 1: Application Entry Point & Core App (`lib/main.dart`)
- Keep `main()` and `MyApp`.
- Remove `HomeScreen` and `RecipeScreen`.
- Import `home_screen.dart`.

#### [MODIFY] [main.dart](file:///C:/Development/PythonProjects/cookify_frontend/lib/main.dart)

### Component 2: Home Screen (`lib/screens/home_screen.dart`)
- Move `HomeScreen` and `_HomeScreenState` into this file.
- Add required imports (`flutter/material.dart`, `flutter_riverpod/flutter_riverpod.dart`, `recipe_screen.dart`, `../providers/recipe_provider.dart`, `../services/recipe_service.dart` if needed).

#### [MODIFY] [home_screen.dart](file:///C:/Development/PythonProjects/cookify_frontend/lib/screens/home_screen.dart)

### Component 3: Recipe Screen (`lib/screens/recipe_screen.dart`)
- Move `RecipeScreen` into this file.
- Add required imports (`flutter/material.dart`, `../services/recipe_service.dart`).

#### [MODIFY] [recipe_screen.dart](file:///C:/Development/PythonProjects/cookify_frontend/lib/screens/recipe_screen.dart)

## Verification Plan

### Automated Tests
- Run `flutter test` to ensure tests pass (if any).
- Run `flutter analyze` to check for compilation or lint errors.

### Manual Verification
- Verify the app compiles and launches successfully on emulator/device.
