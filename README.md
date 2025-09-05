Got it 👍 Since your repo **ShareNet-New** is still in frontend-only stage, the README should explain what ShareNet is, what features are implemented/planned, project structure, and how someone can run it locally.
Here’s a professional but beginner-friendly **README.md** you can directly paste in your repo:

```markdown
# 📱 ShareNet

**ShareNet** is a Flutter-based mobile application designed to make **sharing and borrowing items** simple, transparent, and engaging.  
The project is currently focused on **frontend development** (UI/UX, navigation, dummy data) with plans for Firebase backend integration.

---

## 🚀 Features (Frontend Only - In Progress)

### ✅ Implemented
- **Modular Project Structure**  
  Organized into `screens`, `widgets`, `models`, and `services` for maintainability.
- **Main Screens & Navigation**  
  Home, Feed, Chat, Profile, and Login screens scaffolded with bottom navigation + named routes.
- **Item Model & Dummy Data**  
  Items can be shown as uploads, requests, available items, etc. with placeholder data.
- **Feed Screen**  
  - Filters (`All`, `Requested`, `Available Items`)  
  - Search bar for live filtering (by name, description, tags)  
  - Fixed image overflow (proper aspect ratios + placeholders)  
- **Profile Page**  
  - Tabs: **My Uploads** and **My Requests**  
  - Deadlines and status indicators (active, returned, received)  
  - Options to request/extend deadlines  
  - User stats (uploads, requests, rentals, transactions)  
- **Self-Chat Feature**  
  A personal chat screen (like WhatsApp “Message Yourself”) to save notes, reminders, or links.  
- **Dark/Light Mode**  
  System-based + manual toggle.

### 🔮 Planned Enhancements
- Notifications Center (deadlines, new requests, etc.)  
- Favorites & Bookmarking  
- User onboarding walkthrough  
- Advanced filtering (categories, location, item type)  
- Achievements/badges for user milestones  
- Rich item details (multi-image carousel, location preview)  
- Animated empty states  
- Settings & Feedback page  

---

## 📂 Project Structure
```

lib/
├── main.dart
├── models/
│    └── item.dart
├── screens/
│    ├── home\_screen.dart
│    ├── feed\_screen.dart
│    ├── chat\_screen.dart
│    ├── profile\_screen.dart
│    └── login\_screen.dart
├── widgets/
│    ├── item\_card.dart
│    ├── stat\_card.dart
│    └── ...
└── services/
└── (reserved for future backend integration)

````

---

## 🛠️ Tech Stack
- **Framework:** Flutter (Dart)  
- **UI:** Material Design 3, custom widgets  
- **State Management:** Local state (planned: Provider/Bloc)  
- **Backend (Planned):** Firebase (Auth, Firestore, Storage)

---

## ▶️ Getting Started

### Prerequisites
- [Flutter SDK](https://docs.flutter.dev/get-started/install) installed  
- Android Studio / VS Code with Flutter & Dart extensions  
- A device/emulator to run the app

### Steps
1. Clone the repository:
   ```bash
   git clone https://github.com/<your-username>/ShareNet-New.git
   cd ShareNet-New
````

2. Get dependencies:

   ```bash
   flutter pub get
   ```
3. Run the app:

   ```bash
   flutter run
   ```

---

## 🤝 Contributing

Contributions are welcome!

* Fork the repo
* Create a feature branch
* Commit changes
* Open a Pull Request 🎉

---

## 📌 Status

🚧 **Under active development** – currently frontend only.
Next milestone: backend integration with Firebase (Auth, Database, Storage).

---

## 📜 License

This project is licensed under the MIT License – see the [LICENSE](LICENSE) file for details.

---


