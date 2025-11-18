//
//  ContentView.swift
//  Walls
//
//  Created by Viktor Kysil on 17/11/25.
//

import SwiftUI
import UniformTypeIdentifiers
import AppKit

struct ContentView: View {
	@State private var isHovering = false
	@State private var showRestorePreviousButton = false
	@State private var currentWallpaperURL: URL?
	
	var body: some View {
		VStack() {
			Text("Upload a media file")
				.font(.largeTitle)
				.fontDesign(.default)
				.fontWeight(.bold)
			Text("Supported formats: \(Text(".mp4 .wav .jpg .png").monospaced())")
				.font(.title2)
				.fontDesign(.default)
				.fontWeight(.regular)
			if showRestorePreviousButton {
				Button("Restore previous") {
					if let prevURL = currentWallpaperURL {
						let isSuccess = setWallpaper(to: prevURL)
						showRestorePreviousButton = isSuccess == false
					}
				}
			}
			ZStack {
				RoundedRectangle(cornerRadius: 16)
					.stroke(Color.blue, style: StrokeStyle(
						lineWidth: 2,
						dash: [8, 4]
					))
					.background(
						RoundedRectangle(cornerRadius: 16)
						.fill(isHovering ? Color.blue.opacity(0.1) : Color.clear)
					)
					.animation(.easeInOut(duration: 0.1), value: isHovering)
				
					Image(systemName: "square.and.arrow.up")
						.imageScale(.large)
						.foregroundStyle(.tint)
			}
			.onTapGesture {
				
				let panel = NSOpenPanel()
				panel.allowsMultipleSelection = false
				panel.allowedContentTypes = [.mpeg4Movie, .wav, .jpeg, .png]
				if panel.runModal() == .OK {
					currentWallpaperURL = getWallpaper()
					if let url = panel.url {
						let isSuccess = setWallpaper(to: url)
						if isSuccess {
							showRestorePreviousButton = true
						} else {
							showRestorePreviousButton = false
						}
						
//						do {
//							showRestorePreviousButton = false
//							try NSWorkspace.shared.setDesktopImageURL(
//								url,
//								for: NSScreen.main!,
//								options: [:]
//							)
//							showRestorePreviousButton = true
//						} catch {
//							print("Failed to set desktop image: \(error)")
//						}
					}
				}
			}
			.onHover{ isHovering in
				self.isHovering = isHovering
				
				if (isHovering) {
					NSCursor.pointingHand.push()
				}
				else {
					NSCursor.pop()
				}
			}
			.padding()
		}
		.padding(50)
	}
}

#Preview {
	ContentView()
}
