# Flutter Products App

A Flutter training app built during my Full Stack Web & Mobile bootcamp.

## Features

- Login screen that validates users from a local JSON file
- Products screen that fetches data from the [DummyJSON](https://dummyjson.com) REST API
- Products displayed in a grid using `FutureBuilder` and `GridView`
- API calls separated into a service layer

## Tech Stack

- Flutter & Dart
- [`http`](https://pub.dev/packages/http) package for REST API calls

## Project Structure

```
lib/
├── main.dart
└── App1/
    ├── LoginScreen1.dart        Login screen
    ├── screens/ProductScreen.dart  Products grid
    ├── services/ProductService.dart  API calls
    └── data/
        ├── connection.dart      API base URL
        └── users.json           Sample users for the login demo
```

## Getting Started

```bash
git clone https://github.com/noorsaeedabdullah-lang/mobile_project.git
cd mobile_project
flutter pub get
flutter run
```

> Note: `users.json` contains demo accounts for practice only. A real app would authenticate against a backend with hashed passwords.

<!-- Screenshots: add images here, e.g. ![Products](docs/products.png) -->

## Author

**Noor Saeed** · [GitHub](https://github.com/noorsaeedabdullah-lang)
