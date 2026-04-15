<div align="center">

<!-- Animated Header -->
<img src="https://readme-typing-svg.demolab.com?font=Fira+Code&size=32&duration=3000&pause=1000&color=009688&center=true&vCenter=true&width=600&lines=⏱️+Time+Tracker+App;Built+with+Flutter;Track+Your+Productivity!" alt="Typing SVG" />

<br/>

<!-- Badges -->
![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![License](https://img.shields.io/badge/License-Apache_2.0-green?style=for-the-badge)
![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS%20%7C%20Web-teal?style=for-the-badge)

<br/>

<!-- Wave divider -->
<img src="https://capsule-render.vercel.app/api?type=waving&color=009688&height=120&section=header&text=Time%20Tracker&fontSize=40&fontColor=white&animation=fadeIn" width="100%"/>

</div>

---

## 📖 About The Project

> A beautifully designed **Flutter Time Tracking App** that helps you manage and monitor time spent on various tasks and projects — with full local storage persistence.

<div align="center">
<img src="https://user-images.githubusercontent.com/74038190/212284100-561aa473-3905-4a80-b561-0d28506553ee.gif" width="700"/>
</div>

---

## ✨ Features

<img align="right" src="https://user-images.githubusercontent.com/74038190/229223156-0cbdaba9-3128-4d8e-8719-b6b4cf741b67.gif" width="250"/>

- ⏱️ **Track time** spent on tasks and projects
- 📋 **View all entries** in a clean list
- 📁 **Group entries by project** for better insights
- ➕ **Add time entries** with project, task, date, time & notes
- 🗑️ **Delete entries** easily with one tap
- 💾 **Local storage** — data persists across sessions
- 🗂️ **Manage Projects** — add & delete projects
- ✅ **Manage Tasks** — add & delete tasks
- 🍔 **Hamburger menu** for easy navigation

---

## 🏗️ Project Structure

```
time_tracker/
├── 📄 pubspec.yaml
└── 📁 lib/
    ├── 🎯 main.dart
    ├── 📁 models/
    │   ├── project.dart
    │   ├── task.dart
    │   └── time_entry.dart
    ├── 📁 provider/
    │   └── time_entry_provider.dart
    ├── 📁 screens/
    │   ├── home_screen.dart
    │   ├── add_time_entry_screen.dart
    │   ├── project_management_screen.dart
    │   └── task_management_screen.dart
    └── 📁 widgets/
        ├── add_project_dialog.dart
        └── add_task_dialog.dart
```

---

## 🛠️ Built With

<div align="center">

| Technology | Purpose |
|:---:|:---:|
| ![Flutter](https://img.shields.io/badge/Flutter-02569B?style=flat-square&logo=flutter&logoColor=white) | UI Framework |
| ![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat-square&logo=dart&logoColor=white) | Programming Language |
| ![Provider](https://img.shields.io/badge/Provider-State_Management-orange?style=flat-square) | State Management |
| ![LocalStorage](https://img.shields.io/badge/LocalStorage-Data_Persistence-green?style=flat-square) | Local Data Storage |

</div>

---

## 🚀 Getting Started

### Prerequisites

Make sure you have these installed:

```bash
# Check Flutter
flutter --version

# Check Dart
dart --version

# Check devices
flutter devices
```

### Installation

```bash
# 1. Clone the repository
git clone https://github.com/YourUsername/time_tracker.git

# 2. Navigate into the project
cd time_tracker

# 3. Install dependencies
flutter pub get

# 4. Run the app
flutter run
```

### Run on specific platform

```bash
# Run on Chrome (Web)
flutter run -d chrome

# Run on Android
flutter run -d android

# Run on iOS
flutter run -d ios
```

---

## 📦 Dependencies

```yaml
dependencies:
  provider: ^6.1.2        # State management
  localstorage: ^4.0.0+1  # Persistent local storage
  intl: ^0.18.1            # Date formatting
  collection: ^1.18.0      # Grouping utilities
```

---

## 📱 App Screens

<div align="center">

| Screen | Description |
|:---:|:---:|
| 🏠 Home - All Entries | View all time entries in a list |
| 📁 Home - Grouped | View entries grouped by project |
| ➕ Add Entry | Form to add a new time entry |
| 🗂️ Manage Projects | Add / delete projects |
| ✅ Manage Tasks | Add / delete tasks |

</div>

---

## 🌊 How It Works

```
Launch App
    │
    ▼
Load data from LocalStorage
    │
    ▼
Home Screen (2 Tabs)
    ├── All Entries Tab ──► List of time entries + Delete
    └── Grouped by Projects Tab ──► Entries grouped by project
         │
         ▼
    FAB (+) Button
         │
         ▼
    Add Time Entry Screen
    (Project, Task, Date, Time, Notes)
         │
         ▼
    Save to LocalStorage
```

---

## 💾 Local Storage Structure

Data is stored in the browser/device local storage with these keys:

```json
{
  "projects":    "[{\"id\":\"1\",\"name\":\"Project Alpha\"}]",
  "tasks":       "[{\"id\":\"1\",\"name\":\"Task A\"}]",
  "timeEntries": "[{\"id\":\"...\",\"projectId\":\"1\",\"taskId\":\"1\",\"totalTime\":2.5}]"
}
```

---

## 🤝 Contributing

Contributions are welcome! Here's how:

```bash
# 1. Fork the project
# 2. Create your feature branch
git checkout -b feature/AmazingFeature

# 3. Commit your changes
git commit -m "Add AmazingFeature"

# 4. Push to the branch
git push origin feature/AmazingFeature

# 5. Open a Pull Request
```

---

## 📄 License

This project is licensed under the **Apache 2.0 License** — see the [LICENSE](LICENSE) file for details.

---

## 🙏 Acknowledgements

- [Flutter Documentation](https://docs.flutter.dev/)
- [Provider Package](https://pub.dev/packages/provider)
- [LocalStorage Package](https://pub.dev/packages/localstorage)
- [IBM Skills Network](https://skills.network/) — Original project specification

---

<div align="center">

<!-- Animated footer -->
<img src="https://capsule-render.vercel.app/api?type=waving&color=009688&height=100&section=footer" width="100%"/>

<img src="https://readme-typing-svg.demolab.com?font=Fira+Code&size=16&pause=1000&color=009688&center=true&vCenter=true&width=500&lines=Thanks+for+visiting!+⭐+Star+this+repo+if+helpful!" alt="footer typing" />

**Made with ❤️ using Flutter**

</div>
