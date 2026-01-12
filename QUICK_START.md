# Quick Start Guide 🚀

## Running the Daily Quote App on Your M1 Mac

### Step 1: Open the Project
```bash
cd DailyQuoteApp
open DailyQuote.xcodeproj
```

### Step 2: Wait for Xcode to Index
- Xcode will open and index the project
- Wait for the indexing to complete (progress bar at top)

### Step 3: Select a Simulator
- Click the device selector at the top (next to the scheme)
- Choose: **iPhone 15** or **iPhone 15 Pro**
- Or any iOS 17.0+ simulator

### Step 4: Build and Run
- Press `⌘ + R` (Command + R)
- Or click the ▶️ Play button in the top-left
- The simulator will launch automatically

### Step 5: Use the App!
- The app will open showing a random quote
- Tap **Favorite** to save quotes you like
- Tap **Share** to share via Messages, Mail, etc.
- Tap **New Quote** to get a different quote
- Tap the **Favorites** tab to see your saved quotes

## If You See Any Errors

### "No signing certificate found"
1. Go to project settings (click "DailyQuote" in the navigator)
2. Select the "DailyQuote" target
3. Go to "Signing & Capabilities"
4. Check "Automatically manage signing"
5. Select your Apple ID team

### "Cannot find type 'View' in scope"
- Just wait a bit longer for Xcode to finish indexing
- Try: Product → Clean Build Folder (`⌘ + Shift + K`)

### "Minimum deployment target is 17.0"
- This is normal! The app requires iOS 17.0+
- Make sure you selected an iOS 17+ simulator

## Running on a Physical Device

1. Connect your iPhone/iPad via USB
2. Select your device from the device menu
3. You'll need to add your Apple ID in Xcode:
   - Xcode → Settings → Accounts → Add (+)
4. Build and run as normal

## Features to Try

### Home Screen
- See a beautiful quote on launch
- Tap the heart to favorite it
- Share with friends
- Get new quotes endlessly

### Favorites Screen
- View all your saved quotes
- Share individual favorites
- Remove quotes by tapping the red heart

## Architecture Overview

```
QuoteViewModel (Brain)
    ↓
    ├─ QuoteService (API Calls)
    ├─ PersistenceManager (Storage)
    └─ Views (UI)
        ├─ HomeView
        ├─ FavoritesView
        └─ QuoteCardView
```

## Files You Can Customize

### Colors
- `DailyQuote/Views/ContentView.swift` - Line 16: Tab accent color
- `DailyQuote/Views/QuoteCardView.swift` - Various color definitions

### Quotes
- `DailyQuote/Services/QuoteService.swift` - Lines 39-48: Fallback quotes

### UI Layout
- `DailyQuote/Views/HomeView.swift` - Main screen layout
- `DailyQuote/Views/QuoteCardView.swift` - Quote card design

## Project Structure

```
DailyQuote.xcodeproj/          # Xcode project file
DailyQuote/                     # Source code
  ├── DailyQuoteApp.swift       # App entry point
  ├── Models/
  │   └── Quote.swift           # Quote data model
  ├── Views/
  │   ├── ContentView.swift     # Main tab view
  │   ├── HomeView.swift        # Home screen
  │   ├── FavoritesView.swift   # Favorites list
  │   └── QuoteCardView.swift   # Quote display component
  ├── ViewModels/
  │   └── QuoteViewModel.swift  # App logic
  ├── Services/
  │   ├── QuoteService.swift    # API calls
  │   └── PersistenceManager.swift # Save/load favorites
  └── Assets.xcassets/          # Images and colors
```

## Enjoy the App! 🎉

The app is fully functional and ready to use. Explore the code, customize it, and make it your own!
