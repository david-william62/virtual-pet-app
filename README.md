# Virtual Pet Mobile App

A comprehensive Flutter mobile application featuring a persistent virtual pet with real-time state management, mini-games, social features, and cloud synchronization via Appwrite.

## 🎮 Features Implemented

### ✅ Core Pet System
- **Pet State Management**: Hunger, happiness, health, and energy (0-100 scale)
- **Background Decay**: Automatic state decay with configurable timers
- **Mood System**: Dynamic mood calculation (Happy, Sad, Sick, Tired, Neutral)
- **Gesture Interactions**: Tap, long press, swipe, and shake detection
- **Feeding System**: Multiple food items with rarity levels and effects

### ✅ Authentication
- Email/password registration and login
- User profile management
- Currency system
- Pet creation on first login

### ✅ Mini-Games
- **Reaction Game**: Tap highlighted targets before timeout
- Scoring and reward system
- Energy cost and cooldown mechanics
- Game selection screen with difficulty indicators

### ✅ UI/UX
- Material 3 design with light/dark theme support
- Real-time state indicators with progress bars
- Mood-based pet animations (placeholder for Lottie)
- Responsive layouts and smooth animations

## 📋 Prerequisites

Before running this app, ensure you have:

1. **Flutter SDK** (3.9.2 or higher)
   ```bash
   flutter --version
   ```

2. **Appwrite Account** (Required for backend)
   - Sign up at [https://cloud.appwrite.io](https://cloud.appwrite.io)
   - Create a new project
   - Note your Project ID and Endpoint

3. **Firebase Account** (Required for push notifications)
   - Create a project at [https://console.firebase.google.com](https://console.firebase.google.com)
   - Download `google-services.json` for Android

## 🚀 Setup Instructions

### 1. Clone and Install Dependencies

```bash
cd virtual_pet_app
flutter pub get
```

### 2. Configure Appwrite

1. Open `lib/core/config/appwrite_config.dart`
2. Replace the placeholder values:

```dart
static const String endpoint = 'https://cloud.appwrite.io/v1';
static const String projectId = 'YOUR_PROJECT_ID'; // Replace this
```

3. **Create Appwrite Database Collections**:

In your Appwrite console, create a database named `virtual_pet_db` with the following collections:

#### Collection: `users`
- `id` (string, required)
- `email` (string, required)
- `displayName` (string)
- `friends` (array of strings)
- `currency` (integer, default: 0)
- `petId` (string)
- `createdAt` (datetime)

#### Collection: `pets`
- `id` (string, required)
- `ownerId` (string, required)
- `name` (string, required)
- `state` (object with: hunger, happiness, health, energy, lastUpdated)
- `stats` (object with: strength, intelligence, agility)
- `favoriteFoodId` (string)
- `createdAt` (datetime)

#### Collection: `game_results`
- `userId` (string, required)
- `gameId` (string, required)
- `score` (integer)
- `coinsEarned` (integer)
- `timestamp` (datetime)

### 3. Configure Firebase (Optional for now)

1. Download `google-services.json` from Firebase Console
2. Place it in `android/app/google-services.json`

### 4. Run the App

```bash
# Check for connected devices
flutter devices

# Run on Android emulator/device
flutter run

# Or run in debug mode
flutter run --debug
```

## 🎯 How to Use

1. **Register**: Create an account with email and password
2. **Name Your Pet**: Choose a name for your virtual pet
3. **Interact**: 
   - Tap for small happiness boost
   - Long press for affection
   - Swipe for playful interaction
   - Shake device for excitement
4. **Feed**: Use the Feed button to give food items
5. **Play Games**: Earn coins and boost happiness through mini-games

## 📁 Project Structure

```
lib/
├── core/
│   ├── config/          # Configuration files
│   ├── enums/           # Mood and other enums
│   └── models/          # Data models (Pet, User, Food, etc.)
├── features/
│   ├── auth/            # Authentication screens
│   ├── pet/             # Main pet screen and widgets
│   ├── feeding/         # Feeding system
│   └── games/           # Mini-games
├── providers/           # Riverpod state providers
├── services/            # Backend services (Appwrite, Auth, DB)
└── main.dart           # App entry point
```

## 🔧 Configuration

### Game Balance
Edit `lib/core/config/game_config.dart` to adjust:
- Decay rates (hunger, energy, health)
- Mood thresholds
- Interaction effects
- Reward amounts

### Food Items
Add/modify food items in `lib/core/models/food_item.dart`:
```dart
static const yourFood = FoodItem(
  id: 'your_food',
  name: 'Your Food',
  hungerRestoreValue: 25,
  healthEffect: 5,
  happinessEffect: 10,
  rarity: FoodRarity.uncommon,
);
```

## 🚧 TODO / Not Yet Implemented

- [ ] Firebase Cloud Messaging integration
- [ ] Lottie animations (currently using placeholder visuals)
- [ ] Memory Match game
- [ ] Obstacle Dodge game
- [ ] Training games (Tug, Logic Puzzle, Jump Timing)
- [ ] Social features (Friends, Trading, Multiplayer)
- [ ] Leaderboards
- [ ] Daily challenges
- [ ] Events system
- [ ] Inventory management
- [ ] Sound effects
- [ ] Realtime synchronization
- [ ] Cloud functions

## 🐛 Troubleshooting

### "Appwrite Exception: Project not found"
- Verify your Project ID in `appwrite_config.dart`
- Ensure your Appwrite project is active

### "Database/Collection not found"
- Create the required collections in Appwrite Console
- Match collection IDs exactly as specified in config

### Shake detection not working
- Test on a physical device (emulator may not support accelerometer)
- Grant sensor permissions if prompted

### State not persisting
- Check Appwrite database permissions
- Ensure user is authenticated
- Verify network connection

## 📱 Building for Release

### Android APK
```bash
flutter build apk --release
```

### Android App Bundle (for Play Store)
```bash
flutter build appbundle --release
```

## 🤝 Contributing

This is a learning project. Feel free to:
- Add more mini-games
- Implement social features
- Create custom pet animations
- Improve UI/UX

## 📄 License

This project is for educational purposes.

## 🙏 Acknowledgments

- Flutter & Dart teams
- Appwrite for backend services
- Riverpod for state management
- Material Design 3

---

**Note**: This is a work-in-progress MVP. Many features from the specification are still being implemented. Check the task.md file for current progress.
