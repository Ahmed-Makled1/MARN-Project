# MARN

---

## Overview

MARN is a Flutter-based rental platform that helps property owners and renters manage the full rental journey from property discovery to booking, communication, contracts, and payments. It addresses the need for a single mobile experience that brings property browsing, tenant and owner interaction, and rental administration together. The app is designed for property owners, tenants, and prospective renters who want a more structured way to discover properties and manage rental activity. It exists to simplify everyday rental tasks and reduce the need to rely on disconnected tools.

---

## Short Description

MARN is a mobile real-estate application for discovering properties, managing rentals, and handling communication, contracts, and payments in one place.

---

## Project Description

MARN provides a complete rental workflow for both sides of the marketplace. Users can search and browse available properties, view property details, apply filters, save favorites, and submit booking requests. Owners can add and manage their listings, review incoming requests, and follow contract and payment-related activity through dedicated dashboards. The app also includes in-app chat for direct communication, push notifications for updates, and an assistant chatbot experience for support. From a technical standpoint, the project is built with Flutter and Dart, uses BLoC/Cubit for state management, GoRouter for navigation, and a layered feature-based structure with data, domain, and presentation folders for each feature.

The application also includes profile management, identity verification, roommate preference handling, and localized Arabic/English support. The booking and contract flow integrates digital contract views, document upload/download actions, and payment initiation with Stripe. Overall, the project is a practical example of a cross-platform mobile application that combines real-estate browsing, rental management, and user communication in a unified experience.

---

## Tech Stack

### Framework
- Flutter

### Language
- Dart

### Architecture
- Feature-based layered architecture (data, domain, presentation)

### State Management
- Flutter Bloc / Cubit

### Dependency Injection
- GetIt

### Routing
- GoRouter

### Networking
- Dio
- REST APIs

### Backend & Services
- Firebase Core
- Firebase Cloud Messaging
- Google Sign-In
- Stripe

### Real-Time Communication
- SignalR

### Local Storage
- SharedPreferences

### Media & File Handling
- Image Picker
- File Picker
- Path Provider
- Open File
- Share Plus
- Cached Network Image

### Localization & UI
- Easy Localization
- Material Design
- Flutter Markdown

### Maps
- Flutter Map
- LatLong2

### Utilities
- Intl
- Crypto

---

## Features

### Authentication
- Sign up and login
- Email confirmation
- Password recovery and reset
- Two-factor authentication
- Google sign-in

### Property Discovery
- Browse recommended properties
- Search properties
- Filter properties
- View property details
- Open property locations on a map
- Share property listings
- Save favorites

### Property Management
- Add new property listings
- Edit existing property listings
- View and manage owned properties
- Manage favorite listings

### Rental Workflow
- Submit booking requests
- Review active bookings
- Create and manage contracts
- Upload and download contract documents
- Sign contract-related actions
- Start payment flows with Stripe

### Dashboards
- Renter dashboard
- Owner dashboard
- View booking requests
- View active contracts
- View financial information

### Communication
- Real-time private chat
- View online/offline user status
- Push notifications
- AI assistant chatbot

### Profile & Account
- View and edit profiles
- Change password
- Identity verification
- Edit roommate preferences
- Toggle two-factor authentication

### Matching & Community
- Roommate matching experience
- Update roommate preferences

### Support & Information
- About screen
- Contact screen
- FAQ
- How it works
- Privacy policy
- Terms of use

---

## Project Structure

The application entry point in lib/main.dart initializes Firebase, localization, shared preferences, dependency injection, and BLoC providers before launching a GoRouter-based navigation stack. Feature modules are organized under lib/features, and each module contains data, domain, and presentation layers. Shared infrastructure such as routing, services, theme, widgets, and localization is centralized under lib/core.

---

## Screenshots

> Add application screenshots here.

---

## Getting Started

### Prerequisites
- Flutter SDK 3.9.2 or newer
- Android Studio or VS Code with Flutter support
- An emulator or physical device
- Xcode if you plan to run the app on iOS

### Installation

```bash
cd graduation_project
flutter pub get
```

### Running the project

```bash
flutter run
```

---

## Folder Structure

- lib/core/: shared routes, services, theme, localization, utilities, and widgets
- lib/features/auth/: authentication flow
- lib/features/property/: property discovery and listing management
- lib/features/booking_contracts_payments/: booking, contract, and payment handling
- lib/features/chat/: real-time messaging
- lib/features/chatboot/: assistant chatbot experience
- lib/features/dashboard/: renter and owner dashboards
- lib/features/main_layout/: app shell, navigation, notifications, home, and roommate experience
- lib/features/profile/: profile and account settings
- lib/features/static_screens/: informational and support screens
- assets/: images, fonts, and translations

---

## License

No license file is currently included in this repository.
