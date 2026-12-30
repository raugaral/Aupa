import Cocoa
import FlutterMacOS

@main
class AppDelegate: FlutterAppDelegate {
  private var activity: NSObjectProtocol?

  override func applicationDidFinishLaunching(_ notification: Notification) {
    // No call to super: FlutterAppDelegate does not implement this method, and
    // the exception would silently skip everything below.

    // Reminders have to arrive on time while the window is hidden. Without
    // this, App Nap delays the timer by minutes. The Mac can still sleep.
    activity = ProcessInfo.processInfo.beginActivity(
      options: .userInitiatedAllowingIdleSystemSleep,
      reason: "Showing reminders on time")

    let event = NSAppleEventManager.shared().currentAppleEvent
    let atLogin =
      event?.eventID == kAEOpenApplication
      && event?.paramDescriptor(forKeyword: keyAEPropData)?.enumCodeValue
        == keyAELaunchedAsLogInItem
    // At login there is only the menu bar icon, so leave the Dock at once.
    if atLogin { NSApp.setActivationPolicy(.accessory) }
    (mainFlutterWindow as? MainFlutterWindow)?.startFlutter(
      arguments: atLogin ? ["--at-login"] : [])
  }

  // Closing the window only hides it: the app lives in the menu bar.
  override func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool {
    return false
  }

  override func applicationSupportsSecureRestorableState(_ app: NSApplication) -> Bool {
    return true
  }
}
