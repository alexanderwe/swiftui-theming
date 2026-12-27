//
//  Pixel.swift
//  ThemingTests
//
//  Created by Weiß, Alexander on 22.12.26.
//

#if os(iOS) || os(macOS)
import QuartzCore

/// Reads the color of a single pixel, without making the UI framework resolve any dynamic colors.
///
/// - Returns: The red, green and blue components, each either 0 or 1. For example "101" for magenta.
@MainActor
func pixel(of layer: CALayer?, x: CGFloat, y: CGFloat) -> String? {
    var pixel: [UInt8] = [0, 0, 0, 0]
    guard let layer,
          let space = CGColorSpace(name: CGColorSpace.sRGB),
          let context = CGContext(
              data: &pixel,
              width: 1,
              height: 1,
              bitsPerComponent: 8,
              bytesPerRow: 4,
              space: space,
              bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue
          )
    else { return nil }

    context.translateBy(x: -x, y: -y)
    layer.render(in: context)
    return pixel[0 ..< 3].map { $0 > 160 ? "1" : "0" }.joined()
}
#endif
