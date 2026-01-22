# Tiny macOS GUI Template

A minimal, no-frills starting point for macOS GUI development using Swift and AppKit. Use it for:
- Learning macOS GUI programming
- Adding a native GUI to your CLI tools
- Creating lightweight desktop utilities
- Trying out native macOS development without Xcode

## Why This Template?

- **Minimalist**: Just opens a window and draws some simple graphics
- **No Xcode Required**: Build and run from the command line
- **No App Bundle**: Run directly without worrying about bundles and plists
- **No Mysterious Magic**: Simple, understandable code
- **Perfect for Learning**: Great starting point for:
  - Command-line developers wanting to add a GUI
  - Web/mobile developers trying native macOS
  - Anyone curious about native Mac development
  - Developers who have adopted a Mac for coding on, but not yet making Mac apps
- **Coding AIs know how to use it**: Your AI editor, or agent can turn this into your app idea

## Prerequisites

- macOS 10.13 or later
- Xcode Command Line Tools (includes Swift compiler and build tools)
  ```bash
  xcode-select --install
  ```
  Or download from: [Apple Developer Downloads](https://developer.apple.com/download/more/)

## Getting Started

1. Clone this repository:
   ```bash
   git clone https://github.com/hippietrail/tiny-macOS-GUI-template.git
   cd tiny-macOS-GUI-template
   ```

2. Build and run the application:
   ```bash
   swift run
   ```

## Project Structure

- `Sources/` - Main source code directory
  - `main.swift` - Application entry point
- `Package.swift` - Swift Package Manager configuration

## Customizing the Template

1. Modify `main.swift` to create your own UI
2. Add new Swift files in the `Sources` directory as needed
3. Update `Package.swift` if you add any dependencies

## What's Inside

This template demonstrates:
- Creating windows programmatically
- Basic drawing with AppKit
- Simple event handling
- The minimal structure needed for a Mac GUI app

## Getting Started with macOS GUI

1. **For CLI Developers**: It might be less scary than you think to add a native GUI to your tool
2. **For Web/Mobile Devs**: Try making your first native Mac app
3. **For the Curious**: A gentle introduction to AppKit and macOS UI programming

### Why Not Just Use Electron/Tauri/Qt?

While cross-platform frameworks are great, they come with trade-offs:

- **Missing Native Features**
  - No framework has 100% feature parity with native macOS
  - System integrations might be limited or feel non-native

- **Performance**
  - Native apps use a fraction of the system resources

- **Development Experience**
  - No complex build tools or configurations
  - Simple directory structure
  - Straightforward dependency management (just Swift and AppKit)
  - Direct access to all macOS frameworks
  - No JavaScript/HTML/CSS abstraction layers
  - No complex bundling or packaging required

## License

This project is open source and available under the [MIT License](LICENSE).

## Next Steps

### 1. Port an Existing App
- Convert one of your Electron/Tauri/Qt tools to native macOS
- Compare the responsiveness and resource usage

### 2. Create Language Bindings
Build an FFI example for your favourite language:
- Call the same AppKit APIs as this example to make a GUI in Python or Rust
- Zig, Odin, C3, Gleam, Lua?

### 3. Explore Native Features
- Add native menus and gesture support
- Implement system services
- Create a status bar app
- Work with drag and drop
- Add accessibility features

## Contributing

Feel free to:
- Submit PRs with improvements
- Create example templates (e.g., "with-buttons", "text-editor")
- Share what you've built with this as a starting point

---

Created with ❤️ by [hippietrail](https://github.com/hippietrail)
