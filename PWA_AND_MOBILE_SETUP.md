# PWA and Mobile App Setup Guide

## PWA (Progressive Web App) Setup

Your app is now configured as a PWA! Users can install it on their devices from the browser.

### What's Already Done:
- ✅ Created `public/manifest.json` with app metadata
- ✅ Created `public/sw.js` service worker for offline support
- ✅ Added manifest link to root route
- ✅ Added service worker registration
- ✅ Install prompt component already exists (shows install banner)

### What You Need to Add:

#### 1. App Icons (Required)
Create these icon files in your `public/` folder:
- `icon-192.png` - 192x192 pixels
- `icon-512.png` - 512x512 pixels

You can generate icons from your logo using:
- https://realfavicongenerator.net/
- https://www.favicon-generator.org/
- https://icon.kitchen/

#### 2. Test PWA Installation:
1. Build your app: `bun run build`
2. Serve the dist folder: `bun run preview`
3. Open in Chrome/Edge on desktop or Safari on iOS
4. Look for the install prompt (or click the install icon in the address bar)

## Mobile App Setup (Capacitor)

Your app is configured with Capacitor for building native mobile apps.

### What's Already Done:
- ✅ Capacitor is installed
- ✅ `capacitor.config.ts` is configured
- ✅ iOS and Android platforms are set up

### Build Mobile Apps:

#### Step 1: Build Your Web App
```bash
bun run build
```

#### Step 2: Add Platforms (First Time Only)
```bash
npx cap add android
npx cap add ios
```

#### Step 3: Sync Code to Native Projects
```bash
npx cap sync
```

#### Step 4: Open in IDE
```bash
# For Android (requires Android Studio)
npx cap open android

# For iOS (requires Xcode - Mac only)
npx cap open ios
```

#### Step 5: Build and Run
**Android:**
1. Open Android Studio after running `npx cap open android`
2. Click "Run" button or press Shift+F10
3. Or build APK: `./gradlew assembleDebug` (in android folder)

**iOS:**
1. Open Xcode after running `npx cap open ios`
2. Select a simulator or connected device
3. Click the "Run" button

### Update for Production:
When you deploy your app, update `capacitor.config.ts`:
```typescript
server: {
  url: "https://your-production-url.com",
  cleartext: true,
},
```

Then run `npx cap sync` again.

## Required Assets for Mobile Apps

### App Icons
Place these in the appropriate native project folders:
- Android: `android/app/src/main/res/mipmap-*/ic_launcher.png`
- iOS: Use Xcode's asset catalog

### Splash Screen
- Android: `android/app/src/main/res/drawable/splash.png`
- iOS: Use Xcode's asset catalog

## Quick Reference

### Development Workflow:
```bash
# Start dev server
bun run dev

# Build for production
bun run build

# Sync to Capacitor
npx cap sync

# Open in IDE
npx cap open android  # or ios
```

### Testing PWA:
```bash
# Build and preview
bun run build
bun run preview
```

## Notes:
- PWA works on any device with a modern browser
- Mobile apps provide better performance and native features
- You can distribute mobile apps via:
  - Android: Google Play Store (requires signing)
  - iOS: App Store (requires Apple Developer account, $99/year)
  - Alternative: Direct APK distribution for Android
