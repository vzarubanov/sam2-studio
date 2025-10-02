//
//  ZoomableScrollView+UIKit.swift
//  SAM2-Demo (iPadOS Target)
//

import SwiftUI
import UIKit

struct ZoomableScrollView<Content: View>: UIViewRepresentable {
    @Binding var visibleRect: CGRect
    let content: Content

    init(visibleRect: Binding<CGRect>, @ViewBuilder content: () -> Content) {
        self._visibleRect = visibleRect
        self.content = content()
    }

    func makeUIView(context: Context) -> UIScrollView {
        let scrollView = UIScrollView()
        scrollView.delegate = context.coordinator
        scrollView.minimumZoomScale = 1.0
        scrollView.maximumZoomScale = 20.0
        scrollView.showsVerticalScrollIndicator = true
        scrollView.showsHorizontalScrollIndicator = true

        let hosting = UIHostingController(rootView: content)
        context.coordinator.hostingController = hosting

        hosting.view.translatesAutoresizingMaskIntoConstraints = false
        scrollView.addSubview(hosting.view)

        NSLayoutConstraint.activate([
            hosting.view.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor),
            hosting.view.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor),
            hosting.view.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor),
            hosting.view.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor),
        ])

        return scrollView
    }

    func updateUIView(_ uiView: UIScrollView, context: Context) {
        context.coordinator.hostingController?.rootView = content
    }

    func makeCoordinator() -> Coordinator {
        Coordinator(parent: self)
    }

    class Coordinator: NSObject, UIScrollViewDelegate {
        var parent: ZoomableScrollView
        var hostingController: UIHostingController<Content>?

        init(parent: ZoomableScrollView) {
            self.parent = parent
        }

        func viewForZooming(in scrollView: UIScrollView) -> UIView? {
            // Prefer the hosted view if available; fall back to the first subview.
            return hostingController?.view ?? scrollView.subviews.first
        }

        func scrollViewDidScroll(_ scrollView: UIScrollView) {
            parent.visibleRect = scrollView.bounds
        }

        func scrollViewDidZoom(_ scrollView: UIScrollView) {
            parent.visibleRect = scrollView.bounds
        }
    }
}
