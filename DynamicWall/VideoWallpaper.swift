import AppKit
import AVFoundation

class VideoWallpaper {
	// Singleton instance to keep the window alive
	static let shared = VideoWallpaper()
	
	private var wallpaperWindow: NSWindow?
	private var player: AVQueuePlayer?
	private var looper: AVPlayerLooper?
	private var playerLayer: AVPlayerLayer?
	
	private init() {} // Private init ensures singleton usage
	
	func setVideo(url: URL) {
		guard let screen = NSScreen.main else { return }
		
		// 1. Create the window if it doesn't exist
		if wallpaperWindow == nil {
			setupWindow(screen: screen)
		}
		
		// 2. Setup optimized looping playback
		let asset = AVURLAsset(url: url)
		let item = AVPlayerItem(asset: asset)
		
		// AVQueuePlayer + AVPlayerLooper is the most battery-efficient way to loop
		player = AVQueuePlayer(playerItem: item)
		looper = AVPlayerLooper(player: player!, templateItem: item)
		
		// 3. Setup the visual layer
		if playerLayer == nil {
			playerLayer = AVPlayerLayer(player: player)
			playerLayer?.videoGravity = .resizeAspectFill
			playerLayer?.frame = wallpaperWindow!.contentView!.bounds
			playerLayer?.autoresizingMask = [.layerWidthSizable, .layerHeightSizable]
			
			wallpaperWindow!.contentView?.layer = CALayer()
			wallpaperWindow!.contentView?.wantsLayer = true
			wallpaperWindow!.contentView?.layer?.addSublayer(playerLayer!)
		} else {
			// Reuse existing layer if just changing video source
			playerLayer?.player = player
		}
		
		// 4. Configuration
		player?.volume = 0 // Mute by default
		player?.preventsDisplaySleepDuringVideoPlayback = false // Don't keep Mac awake
		
		// 5. Show window and play
		wallpaperWindow?.makeKeyAndOrderFront(nil)
		player?.play()
	}
	
	func stopVideo() {
		player?.pause()
		player = nil
		looper = nil
		wallpaperWindow?.orderOut(nil) // Hide the video window to reveal standard desktop
	}
	
	private func setupWindow(screen: NSScreen) {
		let newWindow = NSWindow(
			contentRect: screen.frame,
			styleMask: [.borderless], // No title bar
			backing: .buffered,
			defer: false
		)
		
		// CRITICAL: Set level to be behind desktop icons
		// raw value 20 roughly corresponds to kCGDesktopWindowLevel - 1 or similar layering
		newWindow.level = NSWindow.Level(rawValue: Int(CGWindowLevelForKey(.desktopWindow)))
		
		// Ensure it stays put
		newWindow.collectionBehavior = [.canJoinAllSpaces, .stationary, .ignoresCycle]
		newWindow.ignoresMouseEvents = true // Let clicks pass through to desktop icons
		newWindow.backgroundColor = .black
		
		self.wallpaperWindow = newWindow
	}
}


