//
//  ContentView.swift
//  Walls
//
//  Created by Viktor Kysil on 17/11/25.
//

import SwiftUI

struct ContentView: View {
	@State private var isHovering = false
	
    var body: some View {
		VStack() {
			Text("Upload a video")
				.font(.largeTitle)
				.fontDesign(.default)
				.fontWeight(.bold)
			Text("Supported formats: \(Text(".mp4").monospaced()) \(Text(".webm").monospaced()) \(Text(".avi").monospaced()) \(Text(".wav").monospaced())")
				.font(.title2)
				.fontDesign(.default)
				.fontWeight(.regular)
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
