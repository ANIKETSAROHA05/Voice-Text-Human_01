# VTLai Beta — Build Signed & Notarized macOS App

Prereqs: macOS + Xcode, Apple Developer account, `xcrun notarytool`.

1. Set bundle ID and signing team in Xcode.
2. Archive:
   ```bash
   xcodebuild -scheme VTLai -configuration Release archive \
     -archivePath /tmp/VTLai.xcarchive
   ```
3. Export .pkg/.app with notarization:
   ```bash
   xcrun notarytool submit /tmp/VTLai.zip --keychain-profile "AC_NOTARY" --wait
   xcrun stapler staple /path/to/VTLai.app
   ```
4. Validate:
   ```bash
   spctl -a -vvv /path/to/VTLai.app
   codesign --verify --deep --strict /path/to/VTLai.app
   ```
5. Ship dmg/zip.

OPEN: Apple Developer account details, profile name, team ID.
