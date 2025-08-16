# Garmin App Starter 🎯⌚

A minimal starter template for building Garmin Connect IQ applications. Start developing apps for Garmin smartwatches with this ready-to-use project structure.

![Connect IQ](https://img.shields.io/badge/Connect%20IQ-3.2.0+-blue)
![Monkey C](https://img.shields.io/badge/Language-Monkey%20C-green)
![License](https://img.shields.io/badge/License-MIT-yellow)

![Simulator Screenshot](simulator.png)

## Features

- ✅ Minimal "Hello Watch" app ready to run
- 📱 Support for multiple Garmin devices
- 🎮 Input handling (buttons, touch, swipes)
- 📋 Custom menu system with color theming
- 🎨 User-selectable text colors (Settings screen)
- 🌍 All strings in resource files (localization-ready)
- 🛠 Complete build system with Makefile
- 📚 Comprehensive documentation

## Quick Start

### Prerequisites

1. **Install Java (Required for SDK):**
   - The Connect IQ SDK requires Java to run
   - Easy installation via [SDKMAN](https://sdkman.io/):
     ```bash
     curl -s "https://get.sdkman.io" | bash
     sdk install java 11.0.21-tem  # or latest Java 11 LTS
     ```
   - Or download from [Oracle](https://www.oracle.com/java/technologies/downloads/) or [OpenJDK](https://adoptium.net/)

2. **Install Garmin Connect IQ SDK:**
   - Visit [Garmin Developer Portal](https://developer.garmin.com/connect-iq/sdk/)
   - Download SDK for your platform (macOS/Windows/Linux)
   - Follow the [installation guide](https://developer.garmin.com/connect-iq/connect-iq-basics/getting-started/)

3. **Install VS Code Extension (Recommended):**
   - Install the [Monkey C Extension](https://marketplace.visualstudio.com/items?itemName=garmin.monkey-c) for Visual Studio Code
   - Provides syntax highlighting, IntelliSense, debugging, and simulator integration
   - Makes development much easier with code completion and error checking

4. **Generate a developer key:**
   ```bash
   openssl genrsa -out developer_key 4096
   ```

### Setup

1. Clone or download this template:
```bash
git clone https://github.com/farmisen/garmin-app-starter.git my-garmin-app
cd my-garmin-app
```

2. Configure environment:
```bash
cp .envrc.example .envrc
# Edit .envrc to set your SDK path and developer key path
source .envrc
```

3. Build and run:
```bash
make simulator # Start the simulator (first time only)
make run       # Build and load in simulator
```

## Project Structure

```
├── source/                      # Monkey C source files
│   ├── MyWatchApp.mc           # Application entry point
│   ├── MyWatchView.mc          # Main view and UI rendering
│   ├── MyWatchDelegate.mc      # Input handling
│   ├── MyWatchMenuView.mc      # Custom menu with color theming
│   ├── MyWatchSettingsView.mc  # Settings screen with color selector
│   └── MyWatchAboutView.mc     # About screen
├── resources/                  # App resources
│   ├── drawables/             # Icons and images
│   ├── layouts/               # UI layouts
│   ├── menus/                # Menu definitions
│   └── strings/              # Text strings
├── manifest.xml               # App configuration
├── monkey.jungle             # Build configuration
└── Makefile                  # Build automation
```

## Customization Guide

### 1. Rename Your App
- Update `manifest.xml`: Change app entry class and ID
- Update `resources/strings/strings.xml`: Change AppName
- Rename source files to match your app name
- Update Makefile OUTPUT variable

### 2. Add Your Features
- Modify `MyWatchView.mc` for UI and display
- Update `MyWatchDelegate.mc` for input handling
- Add resources (images, fonts) to `resources/`

### 3. Configure Supported Devices
Edit `manifest.xml` to add/remove devices:
```xml
<iq:products>
    <iq:product id="fenix7"/>
    <iq:product id="venu2"/>
    <!-- Add more devices here -->
</iq:products>
```

## Build Commands

| Command | Description |
|---------|-------------|
| `make build` | Compile debug version |
| `make simulator` | Start the Connect IQ simulator |
| `make run` | Build and load in simulator |
| `make release` | Compile release version |
| `make clean` | Remove build artifacts |
| `make help` | Show all commands |

## Deployment

### USB Transfer (Recommended)

#### macOS Users
macOS requires [OpenMTP](https://openmtp.ganeshrvel.com/) for device access:
```bash
brew install --cask openmtp
make release
# Use OpenMTP to transfer .prg file to GARMIN/APPS/
```

#### Windows/Linux Users
```bash
make release
# Copy .prg file to GARMIN/APPS/ on device
```

See [DEPLOY.md](DEPLOY.md) for detailed instructions.

## IDE Setup

### Visual Studio Code (Recommended)
Install the [Monkey C Extension](https://marketplace.visualstudio.com/items?itemName=garmin.monkey-c) for:
- 🎨 Syntax highlighting and code formatting
- 💡 IntelliSense and auto-completion
- 🐛 Built-in debugging support
- 🚀 Direct simulator launch
- ⚠️ Real-time error checking
- 📝 Code snippets and templates

## Development Resources

### Documentation
- [Connect IQ Developer Guide](CLAUDE.md) - Comprehensive development guide
- [API Documentation](https://developer.garmin.com/connect-iq/api-docs/)
- [Monkey C Guide](https://developer.garmin.com/connect-iq/programmers-guide/)
- [Getting Started](https://developer.garmin.com/connect-iq/connect-iq-basics/getting-started/)

### Key APIs
- **WatchUi** - Views, Delegates, Menus
- **Graphics** - Drawing, Colors, Fonts
- **Application** - App lifecycle, Storage
- **System** - Device info, Clock
- **Timer** - Animations, Updates

## Supported Devices

Currently configured for:
- Fenix 7 / 7S / 7X
- Fenix 6S Pro
- Venu 2 / 2S
- Vivoactive 4 / 4S

Add more devices in `manifest.xml`.

## Tips for Success

- 💡 Keep it simple - smartwatches have limited resources
- 🔋 Consider battery life in your design
- 📐 Design for both round and square displays
- 🧪 Test on multiple device types
- 📖 Read the [CLAUDE.md](CLAUDE.md) guide for best practices

## What You Can Build

- ⌚ **Watch Apps** - Games, utilities, tools
- 🕐 **Watch Faces** - Custom time displays
- 📊 **Data Fields** - Activity metrics
- 📱 **Widgets** - Glanceable information

## Contributing

Feel free to improve this template and share your enhancements!

## License

MIT License - Use this template for any purpose.

## Acknowledgments

- Garmin Connect IQ team for the platform
- Community developers for inspiration

---

⚡ Ready to build something amazing? Start coding!

For detailed development guidance, see [CLAUDE.md](CLAUDE.md).

---

*Repository: [github.com/farmisen/garmin-app-starter](https://github.com/farmisen/garmin-app-starter)*