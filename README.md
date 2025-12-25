# Pulse Chat

## ⚡ Overview

**Pulse Chat** is a cutting-edge real-time messaging platform designed to provide an instant, secure, and fluid communication experience. Built with **Flutter** and powered by **Firebase**, it enables users to connect instantly through one-on-one chats and dynamic group conversations. Featuring a sleek dark-themed UI, push notifications, and robust user management, Pulse Chat sets a new standard for personal messaging apps.

## ✨ Key Features

- **🔥 Real-Time Messaging** - Experience zero-latency messaging powered by Firestore live updates.
- **👥 Group Chats** - Create groups, add friends, and collaborate in real-time.
- **🔐 Secure Authentication** - Full sign-up/sign-in flow protected by Firebase Authentication.
- **🔔 Push Notifications** - Never miss a message with instant background alerts via FCM.
- **🎨 Modern Dark UI** - A professionally designed, eye-strain-free interface using modern material design principles.
- **📱 Responsive Profile** - Manage your identity with profile photos and customizable details.
- **⚡ State Management** - Optimized performance using the GetX ecosystem for dependency injection and state handling.

## 🛠️ Technology Stack

This project is built using the industry's best practices and modern technologies:

| Category | Technology | Description |
| :--- | :--- | :--- |
| **Frontend** | Flutter (Dart) | Cross-platform UI toolkit for building natively compiled applications. |
| **State Management** | GetX | High-performance state management and route navigation. |
| **Backend** | Firebase Auth | Secure user authentication and session management. |
| **Database** | Cloud Firestore | NoSQL cloud database for real-time data syncing. |
| **Storage** | Firebase Storage | Robust storage for user profile images and media. |
| **Notifications** | Firebase Messaging | Cloud messaging for targeted notifications. |

## 🏗️ Architecture

The app follows a modular **MVC (Model-View-Controller)** architecture facilitated by GetX, ensuring:
- **Scalability**: Easy to add new features without breaking existing code.
- **Maintainability**: Clear separation of logic (Controllers) and UI (Views).
- **Testability**: Isolated components that are easier to test and debug.

## 🚀 Getting Started

Follow these instructions to get a copy of the project up and running on your local machine.

### Prerequisites

*   [Flutter SDK](https://flutter.dev/docs/get-started/install) (Latest Stable)
*   [Android Studio](https://developer.android.com/studio) or [VS Code](https://code.visualstudio.com/)
*   A Firebase Project

### Installation

1.  **Clone the Repo**
    ```sh
    git remote add origin https://github.com/salmanabid00/Pulse-Chat.git
    ```

2.  **Install Dependencies**
    ```sh
    cd pulse_chat
    flutter pub get
    ```

3.  **Firebase Configuration**
    *   Create a project in the [Firebase Console](https://console.firebase.google.com/).
    *   Enable **Authentication** (Email/Password).
    *   Enable **Firestore Database**.
    *   Enable **Storage**.
    *   Run `flutterfire configure` to link your app.
  
4.  **Run the App**
    ```sh
    flutter run
    ```

## 🤝 Contributing

Contributions are what make the open-source community such an amazing place to learn, inspire, and create. Any contributions you make are **greatly appreciated**.

1.  Fork the Project
2.  Create your Feature Branch (`git checkout -b feature/AmazingFeature`)
3.  Commit your Changes (`git commit -m 'Add some AmazingFeature'`)
4.  Push to the Branch (`git push origin feature/AmazingFeature`)
5.  Open a Pull Request

## 📄 License

Distributed under the MIT License. See `LICENSE` for more information.

---

<p align="center">
  Built with ❤️ by Salman Abid
</p>
