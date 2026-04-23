# Post Test App

A Flutter application developed as a technical assessment. It fetches a list of posts from a public API and displays them with a seamless transition to a details screen. 

## Getting Started

Follow these steps to run the project locally:

1. **Clone the repository:**
   ```bash
   git clone https://github.com/Masayoshl/post_test.git
 

2. **Install dependencies:**
   ```bash
   flutter pub get

3. **Run the application:**
    ```bash
    flutter run

4. **Run Tests:**
    ```bash
    flutter test


## Key Features

* **Feed Screen:** Displays a list of posts fetched via REST API.
* **State Management:** Robust handling of `Loading`, `Loaded`, and `Error` states using **BLoC (Cubit)**.
* **Details Screen:** Detailed view of a selected post.
* **Functional Error Handling:** Implemented a custom `sealed class Result<T>` for predictable and safe error propagation (avoiding try-catch hell in the UI/Controller layers).
* **Unit Tested:** Includes unit tests for both the Repository layer and Cubit.

## Tech Stack

* **Framework:** Flutter `3.41.4` (Dart `3.11.1`)
* **Architecture:** Feature-first Clean Architecture
* **State Management:** `flutter_bloc`
* **Networking:** `dio`
* **Routing:** `go_router`



## Architecture & Project Structure

```text
lib/
 ┣ app/                 # Core application setup (Theme, DI, Router, Utils)
 ┃ ┣ router/            # GoRouter configuration
 ┃ ┗ utils/             # Helpers (e.g., sealed class Result, Logger)
 ┣ core/                # Shared internal logic
 ┃ ┗ network/           # Dio factory and interceptors setup
 ┣ features/            # Feature modules
 ┃ ┣ feed/              # Main Feed Feature
 ┃ ┃ ┣ controller/      # FeedCubit & States
 ┃ ┃ ┣ data/            # DTOs and Repository Implementations
 ┃ ┃ ┣ domain/          # Entities and Repository Interfaces
 ┃ ┃ ┗ ui/              # Pages and localized widgets (PostCard, Flows)
 ┃ ┗ post_details/      # Post Details Feature
 ┗ main.dart            # Entry point
