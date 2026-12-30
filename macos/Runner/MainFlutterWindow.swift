import Cocoa
import FlutterMacOS

class MainFlutterWindow: NSWindow {
  private let project = FlutterDartProject()

  override func awakeFromNib() {
    let flutterViewController = FlutterViewController(project: project)
    let windowFrame = self.frame
    self.contentViewController = flutterViewController
    self.setFrame(windowFrame, display: true)
    // The window also serves as card, panel and break. Without this, macOS
    // could reopen the app with the size of one of those.
    self.isRestorable = false

    RegisterGeneratedPlugins(registry: flutterViewController)

    super.awakeFromNib()
  }

  /// Flutter only starts by itself when the window appears, and this one starts
  /// hidden: Dart decides when to show it.
  func startFlutter(arguments: [String]) {
    project.dartEntrypointArguments = arguments
    _ = (contentViewController as? FlutterViewController)?.engine.run(withEntrypoint: nil)
  }
}
