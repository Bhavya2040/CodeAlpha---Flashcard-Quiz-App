# ✨ Flashcard Quiz App

A premium, modern Flutter application for interactive learning. Master any subject with beautiful, realistic 3D flashcards.

![App Mockup](assets\ouytput3.jpeg)
![App Mockup](assets\output2.jpeg)
![App Mockup](assets\output1.jpeg)  


## 🌟 Key Features

### 🎴 Realistic 3D Flashcards
- **180° Horizontal Flip**: Experience a natural card-flipping motion when revealing answers.
- **Glassmorphism Design**: Elegant UI with frosted glass effects, smooth gradients, and deep shadows.
- **Clear Status Labels**: Every card clearly indicates if you're looking at the 'QUESTION' or 'ANSWER'.

### 📝 Full Customization
- **CRUD Operations**: Seamlessly **Add**, **Edit**, and **Delete** flashcards directly in the app.
- **Dynamic Quiz**: Your custom deck is instantly available for testing.

### 🎯 Interactive Quiz Mode
- **Seamless Navigation**: Navigate through your deck with intuitive 'Previous' and 'Next' controls.
- **Dual Interaction**: Flip cards by tapping them or using the dedicated 'Show Answer' button.
- **Progress Counter**: Always know where you are in your study session.

---

## 🚀 Getting Started

### Prerequisites
- [Flutter SDK](https://docs.flutter.dev/get-started/install) (v3.0.0 or higher)
- Android Studio / VS Code with Flutter extension
- An active emulator or physical device

### Installation
1. **Clone the repository** (if applicable) or enter the project directory.
2. **Fetch dependencies**:
   ```bash
   flutter pub get
   ```
3. **Run the App**:
   ```bash
   flutter run
   ```

## 🛠️ Technology Stack
- **Framework**: [Flutter](https://flutter.dev)
- **Language**: [Dart](https://dart.dev)
- **Math Engine**: `vector_math` for high-performance 3D rotations.

---

## 📂 Project Structure
```text
lib/
├── main.dart           # App entry and Home (Management) Screen
├── models/
│   └── flashcard.dart  # Data structure for cards
└── screens/
    └── quiz_screen.dart # Interactive 3D Quiz HUD
```

---
*Created for CodeAlpha - Task 1: Flashcard Quiz App*
