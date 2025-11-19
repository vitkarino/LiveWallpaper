import AppKit
import UniformTypeIdentifiers

class Wallpaper {
	
	func set(to url: URL) -> Bool {
		guard let screen = NSScreen.main else { return false }
		
		// 1. Check if the file is a Video
		if isVideo(url: url) {
			// Engage the custom video engine
			VideoWallpaper.shared.setVideo(url: url)
			return true
		}
		// 2. Check if the file is an Image
		else {
			// Turn off video engine so the static image is visible
			VideoWallpaper.shared.stopVideo()
			
			do {
				try NSWorkspace.shared.setDesktopImageURL(url, for: screen, options: [:])
				return true
			} catch {
				print("Failed to set wallpaper:", error)
				return false
			}
		}
	}

	func get() -> URL? {
		guard let screen = NSScreen.main else { return nil }
		return NSWorkspace.shared.desktopImageURL(for: screen)
	}
	
	// Helper to detect video types based on extension or UTType
	private func isVideo(url: URL) -> Bool {
		let videoExtensions = ["mp4", "mov", "m4v"]
		return videoExtensions.contains(url.pathExtension.lowercased())
	}
}


