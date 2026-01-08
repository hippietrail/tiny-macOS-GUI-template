import AppKit

class DrawingView: NSView {
    override func draw(_ dirtyRect: NSRect) {
        super.draw(dirtyRect)
        
        NSColor.white.setFill()
        dirtyRect.fill()
        
        NSColor.black.setStroke()
        
        let path = NSBezierPath()
        path.lineWidth = 1
        
        // Draw a grid
        let spacing: CGFloat = 20
        var x = spacing
        while x < bounds.width {
            path.move(to: NSPoint(x: x, y: 0))
            path.line(to: NSPoint(x: x, y: bounds.height))
            x += spacing
        }
        
        var y = spacing
        while y < bounds.height {
            path.move(to: NSPoint(x: 0, y: y))
            path.line(to: NSPoint(x: bounds.width, y: y))
            y += spacing
        }
        
        // Draw a simple spiral
        NSColor.red.setStroke()
        let spiral = NSBezierPath()
        spiral.lineWidth = 2
        
        let cx = bounds.midX
        let cy = bounds.midY
        var angle: CGFloat = 0
        var radius: CGFloat = 10
        
        spiral.move(to: NSPoint(x: cx + radius, y: cy))
        
        for _ in 0..<500 {
            angle += 0.1
            radius += 0.5
            let x = cx + radius * cos(angle)
            let y = cy + radius * sin(angle)
            spiral.line(to: NSPoint(x: x, y: y))
        }
        
        spiral.stroke()
        path.stroke()
    }
}

class AppDelegate: NSObject, NSApplicationDelegate {
    var window: NSWindow?
    
    func applicationDidFinishLaunching(_ notification: Notification) {
        let screen = NSScreen.main ?? NSScreen.screens[0]
        let screenSize = screen.frame.size
        
        let width = screenSize.width * 7/8
        let height = screenSize.height * 7/8
        let x = (screenSize.width - width) / 2
        let y = (screenSize.height - height) / 2
        
        window = NSWindow(
            contentRect: NSRect(x: x, y: y, width: width, height: height),
            styleMask: [.titled, .closable, .resizable],
            backing: .buffered,
            defer: false
        )
        
        window?.title = "Spirograph"
        window?.contentView = DrawingView(frame: NSRect(x: 0, y: 0, width: width, height: height))
        window?.makeKeyAndOrderFront(nil)
        NSApplication.shared.activate(ignoringOtherApps: true)
    }
    
    func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool {
        return true
    }
}

let app = NSApplication.shared
app.setActivationPolicy(.regular)
let delegate = AppDelegate()
app.delegate = delegate
app.run()
