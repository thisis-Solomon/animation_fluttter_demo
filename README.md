# 🎬 Animation Flutter Demo

This is a Flutter demo project built to practice and understand Flutter animations.  
The app demonstrates how to work with **implicit animations** (`AnimatedContainer`, `TweenAnimationBuilder`) and **explicit animations** (`AnimationController`, `AnimatedBuilder`) in Flutter.

---

## ✨ Features & Concepts Practiced

This project covers the following Flutter animation concepts:

1. **Implicit Animations**
    - `AnimatedContainer` → Used to animate the size and border radius of a button with bounce effect.
    - `TweenAnimationBuilder` → Applied scaling animation to the background color container.

2. **Explicit Animations**
    - `AnimationController` → Controlled continuous star rotation.
    - `AnimatedBuilder` → Rotated a star icon with a custom transform.

3. **Gesture Detection**
    - Implemented `GestureDetector` with `onTap` to toggle button size and border radius.

4. **Layout & Composition**
    - Used `Stack` and `Column` to layer and arrange widgets.
    - Applied `MainAxisAlignment` and `CrossAxisAlignment` for layout control.

5. **State Management**
    - Managed animations and button transformations inside a `StatefulWidget` using `setState`.

---

## 🚀 Getting Started

### Prerequisites
- Install [Flutter SDK](https://docs.flutter.dev/get-started/install).
- Ensure you have an IDE (VS Code / Android Studio).

lib/
│
├── main.dart              # Entry point with MaterialApp
└── pages/
└── home_page.dart     # Main UI & animations

### Learning Outcomes

- Through this project, I learned how to:
- Implement implicit animations (AnimatedContainer, TweenAnimationBuilder).
- Use explicit animations (AnimationController, AnimatedBuilder).
- Rotate widgets with Transform.rotate and AnimationController.
- Trigger animations with user gestures (GestureDetector and onTap).
- Organize code into main.dart and pages/ structure.

### Running the App

```bash
# Clone this repository
git clone https://github.com/your-username/animation_flutter_demo.git  

# Navigate to project folder
cd animation_flutter_demo  

# Get dependencies
flutter pub get  

# Run the app
flutter run
