# Mama Fua: Android app (front end)

Android wrapper (Capacitor) around the Mama Fua web app. **Front end only**: data is saved on the phone, and login, matching and M-Pesa are simulated. A backend comes later.

- App ID: `ke.mamafua.app`
- App code: `www/index.html` (no build step)
- Camera permission and portrait lock are added by `scripts/android-setup.sh`

## Option A: build the APK in the cloud (no Android Studio needed)

1. Push this folder to a GitHub repo (branch `main`).
2. Open the **Actions** tab, then **Build APK**, then **Run workflow** (it also runs on every push).
3. When it finishes, download the `mama-fua-debug-apk` artifact, unzip it, and copy `app-debug.apk` to a phone.
4. On the phone, allow "Install unknown apps" for your file manager or browser, then open the APK.

## Option B: build on your computer

Needs Node 20+, JDK 17 and Android Studio (or the Android SDK).

```bash
npm install
npm run android:add     # creates android/, adds camera permission, generates icons
npm run sync            # copies www/ into the Android project
npm run apk             # APK at android/app/build/outputs/apk/debug/app-debug.apk
npm run open            # or open in Android Studio and press Run
```

After changing `www/index.html`, run `npm run sync` again and rebuild.

## Debug APK vs Play Store

The debug APK is for testing and sharing directly. For Google Play you need a signed release **AAB**:
1. Create a keystore: `keytool -genkey -v -keystore mamafua.keystore -alias mamafua -keyalg RSA -keysize 2048 -validity 10000`
2. In Android Studio: Build → Generate Signed Bundle / APK → Android App Bundle.
3. Never commit the keystore (it is in `.gitignore`).

## Connecting the backend later

Deploy the API (for example on Render) and have the app call it over HTTPS. Keep one constant at the top of the script, e.g. `const API='https://mama-fua-api.onrender.com'`, and replace the simulated parts one by one: OTP login, job requests and status, worker verification uploads, photo upload, M-Pesa (Daraja STK Push). Allow the app's origin (`https://localhost`) in the API's CORS settings.

## Notes

- Google Fonts (Nunito) need internet on first load; otherwise a system font is used.
- Icons and splash come from `assets/` through `@capacitor/assets`. Replace `assets/icon-only.png` (1024x1024) with a final logo any time.
- Not tested on a device yet. Check the camera/proof-photo step on a real Android phone first.
