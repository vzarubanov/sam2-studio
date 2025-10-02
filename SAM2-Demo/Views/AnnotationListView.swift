//
//  AnnotationListView.swift
//  SAM2-Demo
//
//  Created by Cyril Zakka on 9/8/24.
//

import SwiftUI
#if canImport(UIKit)
import UIKit
#elseif canImport(AppKit)
import AppKit
#endif

struct AnnotationListView: View {

	@Binding var segmentation: SAMSegmentation
	@State var showHideIcon: Bool = false

	var body: some View {
		HStack {
#if os(macOS)
			let thumbSize = NSSize(width: 25, height: 25)
			let nativeImage = NSImage(cgImage: segmentation.cgImage, size: thumbSize)
			let image = Image(nsImage: nativeImage)
#else
			let thumbSize = CGSize(width: 25, height: 25)
			let nativeImage = UIImage(cgImage: segmentation.cgImage)
			let image = Image(uiImage: nativeImage)
#endif
			image
				.background(.quinary)
				.mask(RoundedRectangle(cornerRadius: 5))

			VStack(alignment: .leading) {
				Text(segmentation.title)
					.font(.headline)
					.foregroundStyle(segmentation.isHidden ? .tertiary : .primary)
				// Uncomment if you want to show firstAppearance:
				// Text(segmentation.firstAppearance)
				//     .font(.subheadline)
				//     .foregroundStyle(.secondary)
			}
			Spacer()
			Button("", systemImage: segmentation.isHidden ? "eye.slash.fill" :"eye.fill", action: {
				segmentation.isHidden.toggle()
			})
			.opacity(segmentation.isHidden ? 1 : (showHideIcon ? 1 : 0))
			.buttonStyle(.borderless)
			.foregroundStyle(.secondary)
		}
#if os(macOS)
		.onHover { state in
			showHideIcon = state
		}
#endif
	}
}
