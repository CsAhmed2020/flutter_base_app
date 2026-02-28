# Flutter Base App

A robust, production-ready Flutter base project following Clean Architecture principles and modern best practices.

## 🏗 Project Structure

The project follows a feature-based Clean Architecture structure to ensure scalability, maintainability, and testability.

### 📂 Directory Overview

- **`lib/core/`**: Contains shared components and infrastructure.
  - `cache/`: Local data persistence (Hive).
  - `config/`: App-wide configurations and environment setups.
  - `di/`: Dependency injection setup using `GetIt`.
  - `error/`: Failure and Exception handling.
  - `network/`: Dio-based API client and networking logic.
  - `streaming/`: Real-time data handling and services.
  - `sync/`: Background synchronization management.
  - `theme/`: Styling, colors, and typography.

- **`lib/features/`**: Contains independent business features.
  - **`auth/`**: Authentication feature.
    - `data/`: Data sources (Local/Remote), models, repositories implementations, and mappers.
    - `domain/`: Pure business logic (Entities, Use Cases, Repository interfaces).
    - `presentation/`: UI components, screens, and state management (BLoC).
  - **`home/`**: Home feature presentation layer.

- **Entry Points**:
  - `main.dart`: Default entry point.
  - `main_dev.dart`: Development environment setup.
  - `main_prod.dart`: Production environment setup.

## 🛠 Tech Stack

- **State Management**: [flutter_bloc](https://pub.dev/packages/flutter_bloc)
- **Dependency Injection**: [get_it](https://pub.dev/packages/get_it)
- **Networking**: [dio](https://pub.dev/packages/dio)
- **Local Storage**: [hive](https://pub.dev/packages/hive)
- **Model Generation**: [freezed](https://pub.dev/packages/freezed) & [json_serializable](https://pub.dev/packages/json_serializable)
- **Data Integrity**: [equatable](https://pub.dev/packages/equatable)

## 🚀 Getting Started

1. **Install Dependencies**:
   ```bash
   flutter pub get
   ```

2. **Generate Models**:
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

3. **Run the App**:
   ```bash
   # For Dev
   flutter run -t lib/main_dev.dart

   # For Prod
   flutter run -t lib/main_prod.dart
   ```

## 📐 Architecture Flow

`UI (Widget)` ↔ `BLoC (State Management)` ↔ `Use Case (Domain)` ↔ `Repository (Domain/Data)` ↔ `Data Source (Data)`
