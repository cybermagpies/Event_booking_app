# Event Ticket Booking App 🎟️

A modern, cross-platform Flutter application for discovering, booking, and managing event tickets. Built with clean architecture, Material 3 design principles, and custom state management without relying on external third-party dependencies.

---

## ✨ Features & Rubric Highlights

* **3-Tab Main Navigation:** Seamlessly switch between **All Events**, **Featured Events**, and **My Bookings**.
* **Dynamic Event Catalog:** Real-time search/filtering structure utilizing custom data models (`Event` & `Booking`).
* **Interactive Event Details:** View event description, location, time, category chips, and image banners.
* **Custom Ticket Quantity Stepper:** Increment/decrement ticket counts with real-time price calculations before confirming bookings.
* **Stateful Booking Management:** Complete state lift lifecycle allows adding new bookings and canceling active reservations with instant UI updates.
* **Material 3 Design System:** Custom theme configuration using seed colors, styled buttons, and elevated cards.
* **Zero Static Analysis Errors:** Formatted and validated against strict Dart/Flutter linter rules (`flutter analyze`).

---

## 📂 Project Architecture & Structure

The repository follows a strict modular structure to maintain code readability and clean separation of concerns:

```text
lib/
├── data/           # Mock event data source
│   └── mock_events.dart
├── models/         # Pure Dart data models
│   ├── booking.dart
│   └── event.dart
├── routes/         # Centralized named routing & route arguments
│   └── app_routes.dart
├── screens/        # Primary application views
│   ├── event_detail_screen.dart
│   ├── home_screen.dart
│   └── my_bookings_screen.dart
├── theme/          # Global Material 3 theme definitions
│   └── app_theme.dart
├── widgets/        # Reusable UI components
│   ├── booking_card.dart
│   ├── event_card.dart
│   └── ticket_stepper.dart
└── main.dart       # Root application entry point
