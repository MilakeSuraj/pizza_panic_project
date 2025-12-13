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

## Architecture and Design Decisions

### Overall Architecture

The app follows a **Model-View-Provider (MVP-like)** pattern using Flutter with Riverpod for state management:

- **Models**: Pure data classes for Pizza, Order, User, and AuthMode.
- **Providers**: Riverpod StateNotifierProviders for managing app state (auth, orders, theme).
- **Views**: Stateless/Stateful widgets organized by feature (screens/auth, screens/home, etc.).

### Key Design Decisions

1. **State Management with Riverpod**:

   - Chosen for its simplicity and compile-time safety over Provider or Bloc.
   - Allows easy testing and separation of business logic.

2. **Drag-and-Drop Order Management**:

   - Implemented using Flutter's Draggable and DragTarget widgets.
   - Provides intuitive UX for status updates without buttons.
   - Includes auto-swipe animation for better feedback.

3. **Theme Support (Light/Dark Mode)**:

   - Dynamic theme switching with persistence.
   - Colors defined as functions of brightness for consistency.
   - Uses Material 3 color schemes.

4. **Audio Feedback**:

   - Audioplayers for success sounds on order placement.
   - Enhances user experience without being intrusive.

5. **File-Based Data Persistence**:

   - Uses JSON files for demo data and shared preferences for user sessions.
   - Simple and doesn't require a backend for demo purposes.

6. **Responsive Design**:
   - Uses MediaQuery and flexible layouts.
   - Supports different screen sizes with adaptive UI.

### Folder Structure Rationale

- `constants/`: Centralized app constants for maintainability.
- `models/`: Data models separate from UI logic.
- `providers/`: State management isolated from widgets.
- `screens/`: Feature-based organization for scalability.
- `utils/`: Shared utilities like themes and helpers.
- `widgets/`: Reusable components to reduce code duplication.

## Time Spent

### Development Timeline

- **Planning and Design**: 1 hour

  - Wireframing UI/UX
  - Defining data models and state management approach

- **Core Implementation**: 3 hours

  - Authentication system
  - Pizza menu and ordering
  - Basic order tracking

- **Advanced Features**: 2 hours

  - Drag-and-drop functionality
  - Animations and audio feedback
  - Theme support

- **Testing and Polish**: 1 hour
  - Bug fixes
  - UI refinements
  - Performance optimization

**Total Development Time**: 7 hours

### Breakdown by Feature

- Authentication: ~1 hour
- Pizza Menu/Details: ~1 hour
- Order Management: ~2 hours
- Drag-and-Drop: ~1 hour
- Theme System: ~0.5 hours
- UI/UX Polish: ~1 hour
- Testing: ~0.5 hours

## Trade-offs Made

### Technical Trade-offs

1. **State Management Choice**:

   - **Riverpod over Bloc**: Simpler for this scale, but less structured for very large apps.
   - **Trade-off**: Easier development vs. potentially less scalable for enterprise-level apps.

2. **Data Persistence**:

   - **File-based over Database**: Simple and no dependencies, but not suitable for production with many users.
   - **Trade-off**: Quick development vs. scalability and data integrity.

3. **Drag-and-Drop Implementation**:
   - **Custom Flutter widgets over Libraries**: Full control and customization, but more complex to implement.
   - **Trade-off**: Better UX control vs. development time.

### UX Trade-offs

1. **Staff-Focused Design**:

   - **Internal tool over Customer app**: Streamlined for operations, but less polished for end-users.
   - **Trade-off**: Efficiency for staff vs. broader appeal.

2. **Animation vs. Performance**:
   - **Rich animations**: Engaging UX, but potential performance impact on low-end devices.
   - **Trade-off**: User experience vs. device compatibility.

### Development Trade-offs

1. **Material 3 Adoption**:
   - **Modern design**: Fresh look, but requires careful theming for consistency.
   - **Trade-off**: Modern aesthetics vs. design system complexity.
