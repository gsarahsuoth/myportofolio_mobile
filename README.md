# myportofolio_mobile

A Flutter portfolio application integrated with a Django REST Framework (DRF) backend.

## Prerequisites

- Flutter SDK (stable channel)
- Dart SDK (included with Flutter)
- Android Studio / Android Emulator, or another supported Flutter device
- A running Django REST Framework backend

## Getting Started

1. Clone this repository:

   ```bash
   git clone https://github.com/<GITHUB_USERNAME>/<FLUTTER_REPOSITORY>.git
   cd myportofolio_mobile
   ```

2. Install dependencies:

   ```bash
   flutter pub get
   ```

3. Generate JSON serialization code:

   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```

4. Run the app using the backend URL for your device (see below).

## Backend Configuration

The app reads the backend base URL from the `API_BASE_URL` Dart environment define.

### Android Emulator

If Django runs on your development computer at port 8000:

```bash
flutter run --dart-define=API_BASE_URL=http://10.0.2.2:8000
```

### Chrome / Web

If Django runs on the same computer:

```bash
flutter run -d chrome --dart-define=API_BASE_URL=http://localhost:8000
```

### Physical Android Device

Use your computer's LAN IP address (not `localhost` or `10.0.2.2`). Keep the phone and computer on the same network and configure Django to accept the connection.

```bash
flutter run --dart-define=API_BASE_URL=http://<YOUR_COMPUTER_LAN_IP>:8000
```

### Backend Repository and Deployed API

- **Django backend repository:** `<PASTE_YOUR_DJANGO_BACKEND_GITHUB_URL_HERE>`
- **Deployed API base URL:** `<PASTE_YOUR_DEPLOYED_API_BASE_URL_HERE>`
- **Education endpoint:** `/api/v1/educations/`
- **Experience endpoint:** `/api/v1/experiences/`

Replace the two placeholders with the actual public backend repository URL and deployed API base URL before submitting. Do not include passwords, API tokens, or other secrets in this README.

To run against the deployed backend:

```bash
flutter run --dart-define=API_BASE_URL=<YOUR_DEPLOYED_API_BASE_URL>
```

## JSON Code Generation

The model classes use `json_serializable`. Whenever an annotated model changes, regenerate its corresponding `*.g.dart` file:

```bash
dart run build_runner build --delete-conflicting-outputs
```

Generated `*.g.dart` files are ignored by Git in `.gitignore` and excluded from static analysis in `analysis_options.yaml`. The CI workflow also runs code generation before building.

## Build a Release APK

```bash
flutter build apk --release --dart-define=API_BASE_URL=<YOUR_DEPLOYED_API_BASE_URL>
```

The APK is generated at:

```text
build/app/outputs/flutter-apk/app-release.apk
```

## GitHub Actions

The workflow is located at `.github/workflows/main.yaml`. It runs on pushes to `main` and pull requests. It also builds a release APK and uploads it as an artifact named `app-release-apk`.

[![CI](https://github.com/<GITHUB_USERNAME>/<FLUTTER_REPOSITORY>/actions/workflows/main.yaml/badge.svg)](https://github.com/<GITHUB_USERNAME>/<FLUTTER_REPOSITORY>/actions/workflows/main.yaml)

Replace `<GITHUB_USERNAME>` and `<FLUTTER_REPOSITORY>` in the badge URL with the actual GitHub owner and Flutter repository name.

To download the APK after a successful workflow run:
1. Open the repository's **Actions** tab.
2. Select a successful workflow run.
3. Find **Artifacts** in the run summary.
4. Download **app-release-apk**.

## Application Features

- Education: authenticated form submission, education list, refresh, and detail view.
- Experience: experience form and related portfolio actions.
- Token-based authentication with the Django REST Framework API.

### Assignment 7

1. A widget tree in Flutter is a hierarchical structure of interconnected widgets that defines your app's layout and user interface. Parent-child relationships work through encapsulation, where parent widgets contain and manage one or more child widgets, passing layout constraints, styles, and data down the tree to determine how and where those children render on the screen.
2. StatelessWidget: The base class for widgets that do not maintain mutable state. It is used to define static UI components whose appearance depends solely on configuration data (MyHomePage, InfoCard, and ItemCard).

Scaffold: Implements the standard Material Design visual layout structure. It provides the framework for the screen, holding major structural elements like the AppBar and the body.

AppBar: A top app bar component that displays the application title ('MyPortfolio') and applies primary theme coloring.

Text: Displays a string of text with customizable styling (used for titles, headings, labels, and button text).

Padding: Applies uniform or directional inner spacing (padding) around its child widget.

Column: A flex layout widget that arranges its children vertically from top to bottom.

Row: A flex layout widget that arranges its children horizontally from left to right (used to layout the three InfoCard widgets side by side).

Center: Centers its child widget horizontally and vertically within the available space.

SizedBox: A box with a specified width or height, primarily used here to create vertical spacing gaps between UI elements.

GridView.count: A scrollable grid layout widget with a fixed number of columns (crossAxisCount: 3) used to render the action buttons neatly.

Card: A Material Design card panel featuring rounded corners and an elevation shadow (used to display NPM, Name, and Class).

Container: A multi-purpose wrapper widget used to apply padding, sizing constraints, and structural styling.

Material: A foundational Material Design surface widget that provides background color (item.color) and acts as a base for touch effects.

InkWell: Wraps a widget to make it interactive, adding a visual ripple (ink splash) animation when the user taps on it via onTap.

Icon: Renders a graphical icon based on a provided IconData reference (such as folders and plus symbols).

SnackBar: A lightweight notification banner that slides up from the bottom of the screen to show the interactive pressed message.
3. The MaterialApp widget is a convenience widget in Flutter that wraps a number of widgets that are commonly required for Material Design applications. It serves as the root of my application, building upon basic low-level widgets (like WidgetsApp) to configure core features such as application-wide routing, localization, navigation, themes, and titles. This widget is commonly used as the root widget:

- Establishes Material Design Infrastructure
Most Flutter apps follow the Material Design guidelines. MaterialApp sets up essential visual and structural standards across the entire app, such as default fonts, ink splashes, and color palettes.

- Centralized Configuration
It acts as a single control center where we can define global properties like theme, darkTheme, title, and initial routing (home, routes), eliminating the need to configure these settings repeatedly on every individual screen.

- Enables Navigation and Overlays
It automatically wires up the Navigator and HeroController, which are crucial for managing page routes, screen transitions, and global overlays like ScaffoldMessenger (used for displaying SnackBars) and dialogs. Without MaterialApp (or its Cupertino equivalent), core UI features like app bars, drawers, and SnackBars will not function properly because they rely on the Material design context it provides.
4. Stateless Widget:
A StatelessWidget is a widget that cannot change its state once it is built. All the values and properties it receives (final fields) are fixed when the widget is created. If I want to change what a StatelessWidget displays, the parent widget must rebuild it with new data. It does not possess a mutable state object or a method like setState(). I used this in my InfoCard, ItemCard, and MyHomePage (in its static layout form) as they are stateless because they simply display data passed down from initialization. A StatelessWidget should be chosen whenever the user interface component is static and its appearance depends solely on the initial configuration parameters passed to it (e.g. Headers, static icons, text labels, structural layout containers, or display-only cards (like my portfolio's education cards or info cards) that do not need to change dynamically based on user interaction or internal logic.)

Stateful Widget:
A StatefulWidget is a widget that can maintain and modify internal state over its lifespan. It consists of two classes: the widget class itself (which is immutable) and a separate State class that stores mutable variables. When data changes inside the State class, calling setState() tells Flutter to redraw the widget tree and reflect the new updates on the screen. Stateful widget will be used in a form with input fields, a like/heart button that toggles colors when clicked, a counter, or a dropdown menu. A StatefulWidget should be chosen whenever the user interface component is static and its appearance depends solely on the initial configuration parameters passed to it.
5. BuildContext is a handle to the location of a widget within the widget tree. It's responsible for tree traversal (Since widgets don't store direct references to their parents or grandparents, Flutter uses the BuildContext to walk up the widget tree until it finds the nearest instance of that ancestor), managing state and scopes (If we try to use a BuildContext that doesn't have the required ancestor above it, Flutter will throw a runtime error), rebuilding control (It ties a specific widget's lifecycle and UI updates to the element tree, ensuring Flutter knows which exact part of the UI needs to be redrawn when state changes.)
6. Hot reload works by injecting updated source code directly into the running Dart Virtual Machine (VM), allowing Flutter to rebuild the widget tree in under a second while preserving the app's current state (such as text entered in forms or active navigation tabs). In contrast, hot restart destroys the existing state completely and re-executes the app from the main() function, taking slightly longer to reset the app back to its initial launch screen without requiring a full native rebuild.

We cannot rely on hot reload and must instead perform a hot restart whenever we modify code that is only evaluated once at startup or affects underlying data structures—such as changes to main(), initState(), global or static variables, enum definitions, or class hierarchies. Additionally, if we add new assets/dependencies in pubspec.yaml or modify platform-specific native code (Java/Kotlin on Android or Swift/Objective-C on iOS), even a hot restart is insufficient, and we must perform a full restart to recompile the native application package.

### Assignment 8

1. In Flutter, Navigator manages a stack of screens (routes), where Navigator.push(), Navigator.pushReplacement(), and Navigator.pop() each play a distinct role in manipulating that stack. Navigator.push() places a new route on top of the current active route without removing the previous one, allowing the user to navigate back to the original screen. In contrast, Navigator.pushReplacement() replaces the current active route with a new one by removing the old route from the stack and putting the new one in its place, which prevents the user from returning to the replaced screen. Meanwhile, Navigator.pop() removes the topmost route from the stack to return the user to the screen directly beneath it.

To open the form from the action card, Navigator.push() (typically paired with MaterialPageRoute) is used because opening a form is a forward, temporary navigation where the user still needs the option to cancel and return to the previous screen via the back button or Navigator.pop(). As for the Home option in the drawer, returning the user to the home screen generally happens in two steps: first, calling Navigator.pop(context) to close the drawer—since an open drawer is technically pushed onto the navigation stack as a route—and then calling Navigator.pushReplacement() (or Navigator.pushNamedAndRemoveUntil() / Navigator.popUntil()) so the home screen is displayed without stacking duplicate home routes in the navigation history.

2. Using Scaffold, AppBar, and Drawer consistently helps maintain the same page structure and navigation across the application. The Scaffold provides the basic layout, the AppBar displays the page title, and the Drawer allows users to navigate between pages without changing the overall interface. For example, the portfolio uses the same indigo background color for the AppBar on both the Education Form and Experience Form pages, creating a consistent visual theme throughout the application.

3. This layout was chosen to make the form simple, organized, and easy to use. Spacing widgets such as Padding and SizedBox provide space between input fields and buttons, making the form easier to read and preventing elements from looking crowded. The SingleChildScrollView allows users to scroll through the form when the screen is too small to display all its contents at once, ensuring that every input field and the Save button remain accessible, even when the keyboard is open.

4. GlobalKey<FormState> is used to identify and access the form's state, while validator defines the validation rules for each input field. When the Save button is pressed, validate() checks all fields against their validators and displays an error message next to any invalid input. For example, the form rejects an empty Institution Name because it is a required field. Choosing an input widget or keyboard type alone is insufficient because it only guides the user on what kind of input to enter but does not guarantee that the entered value is valid.

## AI Disclosure

AI tools were used as a learning and debugging assistant during development. They helped explain Flutter concepts, suggest implementation approaches for API integration and form handling, and identify possible code issues. Suggestions were reviewed and adjusted to fit the existing project structure and assignment requirements. The developer remained responsible for reviewing the implementation and verifying the final changes.

### Assignment 9

1. Using @JsonSerializable(fieldRename: FieldRename.snake) and @JsonKey(includeToJson: false) instead of building raw Map<String, dynamic> objects inside widgets enforces type safety, keeps UI code decoupled from backend naming conventions, and prevents serialization mistakes at compile time rather than failing silently at runtime. In Dart widgets, hand-written maps easily suffer from typos in keys, mismatched casing (camelCase in Dart vs. snake_case in REST APIs), or accidental inclusion of client-only or server-managed fields when encoding payloads.

For example, in a profile or user model, omitting @JsonKey(includeToJson: false) on a read-only field like id or created_at could cause toJson() to send those fields back during an update or creation request, leading to backend validation errors or unintended overwrites—while @JsonSerializable(fieldRename: FieldRename.snake) automatically maps fields like profilePictureUrl to profile_picture_url so a single typo in a string key won't break the API contract.

2. Initializing the Future in initState() rather than build() prevents FutureBuilder from firing duplicate network requests and resetting back to a loading state every time build() re-runs on parent rebuilds, theme/media changes, or setState(), ensuring the same async operation is tracked consistently across the widget's lifecycle. Meanwhile, throwing an ApiException instead of returning null on a non-2xx HTTP response preserves vital failure context—such as status codes (401, 404, 422, 500) and backend error messages—and routes errors cleanly through try/catch or AsyncSnapshot.hasError, rather than conflating failures with empty data or causing obscure downstream null errors.

3. Django’s SessionAuthentication relies on server-side session records paired with an HTTP cookie and CSRF protection, making it ideal for browser-based Django views and admin access where cookie handling is automatic, whereas DRF’s TokenAuthentication uses a bearer token (Authorization: Token <key>) sent explicitly with each request and does not depend on browser cookies or CSRF tokens. myportfolio_mobile uses TokenAuthentication because native mobile HTTP clients do not naturally manage browser cookie jars or CSRF flows like a web browser, while keeping SessionAuthentication enabled on the Django backend preserves cookie-authenticated access for browser clients, Django admin, and browsable API sessions alongside token-based mobile requests.

4. In .github/workflows/main.yaml, the build job delegates to very_good_workflows to run Flutter quality gates under the hood—such as flutter analyze, dart format --output=none --set-exit-if-changed ., and flutter test with coverage—while the build_apk job compiles and packages the Android .apk artifact after verification passes. Generated *.g.dart files (from json_serializable or build_runner) are gitignored because they are deterministic build artifacts derived from annotated source models, so keeping them out of Git avoids noisy diffs, merge conflicts, and stale generated code, while CI and local developers generate them on demand via dart run build_runner build before analyzing or building.

## AI Disclosure
Generative AI (Gemini) was used as a learning and development aid during this task—specifically to help summarize conceptual questions regarding JSON serialization, FutureBuilder lifecycle behavior, DRF token authentication, and CI/CD workflows, as well as to format single-line if statements into block braces in EducationFormPage. All informations and explanations were reviewed, verified, and adapted by the author.