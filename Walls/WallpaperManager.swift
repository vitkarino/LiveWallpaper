//
//  Untitled.swift
//  Walls
//
//  Created by Viktor Kysil on 18/11/25.
//
import AppKit

func setWallpaper(to url: URL) -> Bool {
	guard let screen = NSScreen.main else { return false }

		do {
			try NSWorkspace.shared.setDesktopImageURL(url, for: screen, options: [:])
			return true
		} catch {
			print("Failed to set wallpaper:", error)
			return false
		}
}

func getWallpaper() -> URL? {
	guard let screen = NSScreen.main else { return nil }
	return NSWorkspace.shared.desktopImageURL(for: screen)
}

