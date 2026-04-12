# Smart Utility Toolkit

A high-performance Flutter application built for everyday productivity.  
This app combines three essential tools into one seamless experience:

- Unit Converter  
- Currency Converter  
- World Clock  

The project focuses on clean architecture, efficient state management, and a consistent user interface.

---

## Features

### Unit Converter
Convert between different measurement units with precision and minimal latency.  
Supports multiple categories with a simple and responsive interface.

### Currency Converter
Convert between currencies using a pivot-based approach (USD as base) to ensure consistency and simplicity in calculations.

### World Clock
View real-time clocks for multiple locations with a clean and readable layout.

---

## Screenshots

<p align="center">
  <img src="asset/screenshot/dashboard.png.jpeg" width="220"/>
  <img src="asset/screenshot/unit_converter.png.jpeg" width="220"/>
  <img src="asset/screenshot/currency_converter.png.jpeg" width="220"/>
  <img src="asset/screenshot/world_clock.png.jpeg" width="220"/>
</p>

---

## Architecture

The app follows a Provider-based architecture focused on separation of concerns and performance.

### Key Principles

- Business logic is separated from UI  
- Each feature has its own dedicated provider  
- UI updates are optimized using `Selector`  
- Rebuilds are minimized to only affected widgets  

## Structure Overview

```
lib/
│
├── screens/
│   ├── unit/
│   ├── currency/
│   └── clock/
│
├── providers/
│   ├── unit_provider.dart
│   ├── currency_provider.dart
│   └── clock_provider.dart
│
└── widgets/
```
---

## State Management

The app uses the `provider` package with a combination of:

- `ChangeNotifier` for state handling  
- `Selector` for fine-grained UI updates  

This ensures:

- better performance  
- cleaner rebuild cycles  
- improved scalability  

---

## Key Design Decisions

### Reset on Screen Entry
Each screen resets its state when opened to prevent stale or previously computed values from persisting.

### Currency Conversion Strategy
All conversions follow a two-step process:

1. Convert from source currency to USD  
2. Convert from USD to target currency  

This keeps the logic simple and consistent.

### Input Handling
- Invalid inputs default to `0.0`  
- Formatting ensures clean output (no unnecessary decimals)  

---

## Getting Started

### Prerequisites

- Flutter SDK  
- Dart SDK  
- Android Studio / VS Code  

### Installation

```bash
git clone <your-repo-url>
cd smart-utility-toolkit
flutter pub get
flutter run