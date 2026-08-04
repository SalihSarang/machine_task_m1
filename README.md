# Machine Task Flutter Application 🚀

A modern Flutter application implementing **Clean Architecture**, **BLoC Pattern**, and **Dart Isolates** for high-performance background execution and smooth UI rendering.

---

## 🌟 Key Highlights & Tech Stack

* **Architecture**: Clean Architecture (Data, Domain, Presentation Layers)
* **State Management**: `flutter_bloc` / BLoC Pattern
* **Multithreading**: **Dart Isolates (`Isolate.run`)** used for offloading heavy JSON decoding off the main UI thread.
* **Testing Architecture**: Production-grade **Unit Testing** & **Widget Testing** using `mocktail`, `bloc_test`, and `flutter_test`.
* **UI & Responsiveness**: `flutter_screenutil`, `google_fonts`, `flutter_svg`, `carousel_slider`
* **Networking**: `http` package with environment configuration via `flutter_dotenv`

---

## 🏗️ Architecture Overview

The app follows Clean Architecture principles organized by feature modules:

```text
lib/
├── core/
│   └── env.dart                       # Environment & Base URLs
├── features/
│   ├── bottom_nav/                    # Navigation & Main shell
│   ├── home_screen/                   # Home screen UI sections & components
│   └── notification_screen/           # Notification Feature (Isolate powered)
│       ├── data/
│       │   ├── datasources/           # Remote Data Source (Isolate JSON parsing)
│       │   ├── models/                # Notification JSON Data Models
│       │   └── repositories/          # Repository Implementation
│       ├── domain/
│       │   ├── entities/              # Core Business Entities
│       │   ├── repositories/          # Abstract Repository Interfaces
│       │   └── usecases/              # Business Use Cases
│       └── presentation/
│           ├── bloc/                  # BLoC, Events & States
│           ├── screens/               # Main Notification Screen
│           ├── utils/                 # Utilities (Time Formatter, Factory)
│           └── widgets/               # UI Components & Cards
└── main.dart                          # Application Entry point
```

---

## ⚡ Dart Isolates Integration (Notification Screen)

To prevent UI frame drops and keep 60 FPS / 120 FPS animations silky smooth, the **Notification Module** parses incoming remote API JSON payloads inside a **separate Dart Isolate**.

### Why Isolates?
* Standard `async/await` in Dart runs on the **Main UI thread**.
* Executing heavy JSON decoding (`json.decode`) or model mapping on the main thread causes UI stutter/jank.
* By using **`Isolate.run()`** with a **`static` parsing method**, the CPU-intensive decoding work is offloaded to a background thread without capturing unsendable objects (`http.Client` or `BuildContext`).

---

## 🧪 Comprehensive Unit & Widget Testing

The testing suite explicitly separates **Unit Testing** and **Widget Testing**, adhering to clean code standards (AAA / Given-When-Then patterns, Fixtures, Mocktail, and `bloc_test`):

```text
test/
├── helpers/
│   └── notification_fixtures.dart                          # Shared test fixtures
└── features/
    └── notification_screen/
        ├── data/
        │   └── models/
        │       └── notification_model_test.dart            # [Unit Testing] JSON mapping
        ├── domain/
        │   └── usecases/
        │       └── get_notifications_usecase_test.dart     # [Unit Testing] UseCase logic
        └── presentation/
            ├── bloc/
            │   └── notification_bloc_test.dart             # [Unit Testing] BLoC states
            └── widgets/
                └── notification_card_widget_test.dart      # [Widget Testing] UI Component
```

### Run Tests Command
```bash
flutter test
```

**Execution Output**:
```text
00:00 +2: [Unit Testing] NotificationModel Data Mapping Tests
00:00 +4: [Unit Testing] GetNotificationsUseCase Domain Tests
00:01 +7: [Unit Testing] NotificationBloc State Management Tests
00:01 +8: [Widget Testing] NotificationCard Widget Tests
00:01 +8: All tests passed!
```
