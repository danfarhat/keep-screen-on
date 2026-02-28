================================================================================
SCREEN ALIVE - Android APK for Air Quality Monitor
================================================================================

This package contains two solutions to keep your mobile/tablet screen ON
while displaying the air quality monitor data:

--------------------------------------------------------------------------------
OPTION 1: WEB APP (EASIEST - No Installation Required)
--------------------------------------------------------------------------------

Folder: WebApp/

HOW TO USE:
1. Copy the WebApp folder to your phone/tablet
2. Open index.html in Chrome or any modern browser
3. Enter your Wemos IP address (default: 192.168.4.1)
4. Click "Keep On" button to prevent screen sleep
5. Click fullscreen button for full display

FEATURES:
- Works on ANY device (Android, iOS, tablets)
- No app installation needed
- Uses Wake Lock API to keep screen on
- Fullscreen mode support
- Can be "installed" as PWA (Progressive Web App)

TO INSTALL AS APP (PWA):
- Android Chrome: Menu → Add to Home screen
- iOS Safari: Share → Add to Home Screen

--------------------------------------------------------------------------------
OPTION 2: NATIVE ANDROID APK
--------------------------------------------------------------------------------

Folder: Android Project files in app/src/

HOW TO BUILD:
1. Install Android Studio from https://developer.android.com/studio
2. Open this ScreenAlive folder in Android Studio
3. Wait for Gradle sync to complete
4. Click Build → Build Bundle(s) / APK(s) → Build APK(s)
5. APK will be at: app/build/outputs/apk/release/app-release-unsigned.apk

OR run BUILD_APK.bat (requires Android SDK)

FEATURES:
- Native Android WebView
- Automatic screen wake lock
- Fullscreen display
- Back button navigation
- Optimized for tablets and phones

--------------------------------------------------------------------------------
USAGE INSTRUCTIONS
--------------------------------------------------------------------------------

1. Connect your phone/tablet to the Wemos WiFi:
   - SSID: AIR-XXXXXX (check Wemos display)
   - Password: airXXXXXX

2. Open the app/webpage

3. The default URL is 192.168.4.1 (Wemos default IP)

4. Click "Keep On" or "Keep Screen On" button

5. Screen will stay ON while displaying air quality data

--------------------------------------------------------------------------------
TROUBLESHOOTING
--------------------------------------------------------------------------------

Q: Screen still turns off
A: Make sure you clicked "Keep On" button. Some devices need battery 
   optimization disabled for the browser/app.

Q: Cannot connect to 192.168.4.1
A: Make sure you're connected to the Wemos WiFi network, not mobile data.

Q: Webpage shows error
A: Check that the Wemos is powered on and the PIC is running properly.

--------------------------------------------------------------------------------
TECHNICAL DETAILS
--------------------------------------------------------------------------------

- Min Android Version: 5.0 (API 21)
- Target Android Version: 14 (API 34)
- Permissions: INTERNET, WAKE_LOCK
- Screen Orientation: Any (auto-rotate)

================================================================================
