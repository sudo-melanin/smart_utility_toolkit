# Smart Utility Toolkit

A Flutter-based productivity application that brings together essential everyday tools into a single, cohesive experience.

The app is designed with a focus on clean architecture, efficient state management, and consistent user experience across all modules.

---

## Overview

This application combines four core utilities:

- Unit Converter
- Currency Converter
- World Clock
- Task Manager

Each module is built to be lightweight, responsive, and easy to use, while maintaining a unified design system.

---

## Features

### Unit Converter
Supports conversion across multiple measurement categories such as length and weight.  
Uses a pivot-based system to ensure accurate and scalable conversions.

### Currency Converter
Handles currency conversion using a USD-based pivot model.  
Provides consistent results across supported currencies with simple logic.

### World Clock
Displays real-time time across multiple global locations.  
Built with a centralized ticker system for efficient updates.

### Task Manager
Allows users to:

- create tasks
- mark tasks as completed
- edit existing tasks
- delete tasks

All tasks are stored locally on the device, ensuring offline access and persistence after the app is closed.

---

## Screenshots

<p align="center">
  <img src="asset/screenshot/currency_converter.png.jpeg" width="200"/>
  <img src="asset/screenshot/unit_converter.png.jpeg" width="200"/>
  <img src="asset/screenshot/currency_converter.png.jpeg" width="200"/>
  <img src="asset/screenshot/world_clock.png.jpegjpeg" width="200"/>
  <img src="asset/screenshot/task_manager.png.jpeg" width="200"/>
</p>

---

## Architecture

The app follows a Provider-based architecture focused on separation of concerns and performance.

### Key Principles

- Business logic is separated from UI  
- Each feature has its own dedicated `provider`  
- UI updates are optimized using `Selector`  
- Rebuilds are minimized to only affected widgets  

---

## Structure Overview

```text
lib/
│
├── features/
│   ├── unit_converter/
│   ├── currency/
│   ├── world_clock/
│   └── task_manager/
│
├── core/
│
└── main.dart
```
---

## State Management

---

The application uses the `provider` package with:

- `ChangeNotifier` for managing state
- `Selector` for optimized UI updates

This ensures:

- better performance
- cleaner rebuild cycles
- improved scalability

## Data Persistence

---

The Task Manager module uses local storage to persist user data on-device.

This ensures:

- tasks remain available after app restart
- full offline functionality
- no dependency on external services

## Key Design Decisions
### Separation of Concerns

Business logic is handled inside `providers`, while UI components remain focused on presentation.

### Pivot-Based Conversions

Both unit and currency conversions use a base unit approach, simplifying calculations and improving scalability.

### Reset on Screen Entry

Each screen resets its state when opened to prevent stale or previously computed values from persisting.

### Input Handling
- Invalid inputs default to `0.0`
- Formatting ensures clean output without unnecessary decimals

## Getting Started

### Prerequisites
- Flutter SDK
- Dart SDK
- Android Studio or VS Code

## Installation

```bash
git clone https://github.com/sudo-melanin/smart_utility_toolkit.git
cd smart_utility_toolkit
flutter pub get
flutter run

```

## Stage 1 Update

This version extends the initial application by introducing a Task Manager module with full CRUD functionality and offline persistence, while maintaining the existing architecture and UI consistency.
