# Deploying Your App to a Garmin Watch

## Prerequisites

1. **Install the Garmin Connect IQ SDK:**
   - Visit https://developer.garmin.com/connect-iq/sdk/
   - Download the SDK for your platform
   - Follow the installation instructions

2. **Generate a developer key:**
   ```bash
   openssl genrsa -out developer_key 4096
   ```

3. **Setup environment:**
   ```bash
   cp .envrc.example .envrc
   # Edit .envrc to set your SDK path and developer key path
   source .envrc
   ```

## Method 1: Using USB Cable (Direct Transfer)

### For macOS Users
macOS doesn't natively support MTP (Media Transfer Protocol). Use **OpenMTP**:

1. **Install OpenMTP:**
   - Download from https://openmtp.ganeshrvel.com/
   - Or install via Homebrew: `brew install --cask openmtp`

2. **Build the release version:**
   ```bash
   make release
   ```

3. **Transfer the app:**
   - Connect your watch via USB
   - Open OpenMTP
   - Navigate to GARMIN/APPS folder
   - Drag and drop your `.prg` file (default: `MyWatchApp.prg`)
   - Safely disconnect

### For Windows/Linux Users

1. **Build the release version:**
   ```bash
   make release
   ```

2. **Transfer the app:**
   - Connect your watch via USB
   - It should appear as a removable drive
   - Copy your `.prg` file to GARMIN/APPS folder
   - Safely eject the device

## Method 2: Using Connect IQ Store (Developer Preview)

1. **Build the release version:**
   ```bash
   make release
   ```

2. **Upload to Connect IQ Developer Portal:**
   - Go to https://apps.garmin.com/en-US/developer/upload
   - Log in with your Garmin developer account
   - Upload the .prg file as a beta/test app
   - Install it from the Connect IQ app on your phone

## Running the App on Your Watch

1. Press the START button on your watch
2. Scroll to find your app in the apps list
3. Select it to launch

## App Controls

### Main Screen
- **MENU:** Open the app menu (Settings, About)
- **SELECT:** Log action (for debugging)
- **BACK:** Exit the app
- **Swipe gestures:** Detected and logged

### Menu Screen
- **UP/DOWN:** Navigate between menu items
- **SELECT:** Open selected screen
- **BACK:** Return to main screen

### Settings Screen
- **SELECT:** Cycle through color options (White → Green → Blue → Red)
- **BACK:** Return to menu

### About Screen
- **BACK:** Return to menu

## Testing in Simulator First

1. **Start the simulator:**
   ```bash
   make simulator
   ```

2. **Build and test:**
   ```bash
   make run
   ```

## Troubleshooting

- If the app doesn't appear, restart your watch
- Make sure your watch firmware is up to date
- Verify your device is listed in manifest.xml
- Check that the .prg file size is reasonable (typically under 1MB)
- Ensure the app ID in manifest.xml is unique
- If `make run` fails, ensure the simulator is running first with `make simulator`