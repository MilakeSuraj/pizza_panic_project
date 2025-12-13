# Pizza Panic – Staff Order Management System

![Pizza Panic](https://img.shields.io/badge/Pizza%20Panic-Flutter%20Pizza%20Delivery%20App-orange?style=for-the-badge)

![Banner](<https://github.com/MilakeSuraj/Tic_Tac_Toe_Game/blob/main/Beige%20Modern%20Elegant%20Personal%20LinkedIn%20Banner%20(1).png?raw=true>)

---

# Project Overview

**_A Flutter app for "Mamma Mia's Pizza Palace" - an internal staff order management and tracking system._**

This is an **internal operations tool** designed for restaurant staff (kitchen staff, delivery managers, supervisors) to track and manage pizza orders in real-time. It is **NOT a customer-facing ordering app**.

**Purpose:**

- Kitchen staff: View orders, update status from "Placed" → "Preparing"
- Delivery managers: Track orders being delivered, update to "On the Way" → "Delivered"
- Supervisors: Monitor all operations and order progress

**Features:**

- **User Authentication**: Login and signup functionality with persistent sessions
- **Pizza Menu**: Browse available pizzas with images, descriptions, and prices
- **Order Placement**: Intuitive interface for placing pizza orders
- **Order Tracking**: Real-time order status updates with drag-to-swipe tabs
  - Placed → Preparing → Out for Delivery → Delivered

## 📸 Screenshots

<p align="center">
  <img src="Screenshots/1.jpg" width="45%">
  <img src="Screenshots/2.jpg" width="45%">
</p><br>

<p align="center">
  <img src="Screenshots/3.jpg" width="45%">
  <img src="Screenshots/4.jpg" width="45%">
</p><br>

<p align="center">
  <img src="Screenshots/5.jpg" width="45%">
  <img src="Screenshots/6.jpg" width="45%">
</p><br>

<p align="center">
  <img src="Screenshots/7.jpg" width="45%">
  <img src="Screenshots/8.jpg" width="45%">
</p><br>

<p align="center">
  <img src="Screenshots/9.jpg" width="45%">
  <img src="Screenshots/10.jpg" width="45%">
</p><br>

<p align="center">
  <img src="Screenshots/11.jpg" width="45%">
  <img src="Screenshots/12.jpg" width="45%">
</p>

## Project Structure

```
pizza_panic_project/
├── android/                 # Android platform code
├── ios/                     # iOS platform code
├── lib/                     # Main Flutter application code
│   ├── constants/           # App constants (colors, strings, etc.)
│   ├── models/              # Data models (Pizza, Order, User, etc.)
│   ├── providers/           # Riverpod state management providers
│   ├── screens/             # UI screens
│   │   ├── auth/            # Authentication screens (login/signup)
│   │   ├── home/            # Home screen with pizza menu
│   │   ├── orders/          # Order tracking screens
│   │   ├── profile/         # User profile screen
│   │   └── splash/          # Splash screen
│   ├── utils/               # Utility functions and themes
│   └── widgets/             # Reusable UI widgets
├── assets/                  # Static assets
│   ├── images/              # Pizza images and backgrounds
│   ├── pizzas.json          # Pizza menu data
│   └── users.json           # User data for demo
├── test/                    # Unit and widget tests
└── pubspec.yaml             # Flutter dependencies and configuration
```

## Getting Started

### Prerequisites

- Flutter SDK (>=2.18.0 <3.0.0)
- Dart SDK
- Android Studio or VS Code with Flutter extensions
- Android/iOS emulator or physical device

### Installation

1. Clone the repository:

```bash
git clone https://github.com/MilakeSuraj/pizza_panic_project.git
cd pizza_panic_project
```

2. Install dependencies:

```bash
flutter pub get
```

3. Run the app:

```bash
flutter run
```

## Dependencies

- **flutter_riverpod**: State management
- **audioplayers**: Audio playback for notifications
- **shared_preferences**: Local data persistence
- **path_provider**: File system access
- **transparent_image**: Image loading
- **uuid**: Unique ID generation
- **animated_confirm_dialog**: Animated dialogs
- **device_preview**: Device preview for testing

## State Management

The app uses Riverpod for state management with the following providers:

- `authProvider`: User authentication state
- `ordersProvider`: Order management and tracking

## Data Models

- `Pizza`: Pizza menu items
- `Order`: Customer orders with status tracking
- `User`: User authentication data

## Demo Data

The app includes sample data:

- **Pizzas**: Predefined menu items in `assets/pizzas.json`
- **Users**: Demo user accounts in `assets/users.json`
