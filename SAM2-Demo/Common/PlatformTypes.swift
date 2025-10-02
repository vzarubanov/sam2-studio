#if canImport(UIKit)
import UIKit
public typealias NativeImage = UIImage
public typealias NativeSize = CGSize
public typealias NativeColor = UIColor
#elseif canImport(AppKit)
import AppKit
public typealias NativeImage = NSImage
public typealias NativeSize = NSSize
public typealias NativeColor = NSColor
#endif
