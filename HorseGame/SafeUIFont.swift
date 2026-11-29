import SwiftUI
import UIKit

/// Cheap runtime clamp for SwiftUI fonts so a corrupted literal cannot rebuild a
/// Metal glyph atlas past the simulator's 8192 texture limit.
enum SafeUIFont {
    static let maxPointSize: CGFloat = 200
    static let maxTracking: CGFloat = 50

    static func clampSize(_ size: CGFloat) -> CGFloat {
        min(max(size, 1), maxPointSize)
    }

    static func clampTracking(_ value: CGFloat) -> CGFloat {
        min(max(value, -maxTracking), maxTracking)
    }

    static func system(size: CGFloat, weight: Font.Weight = .regular, design: Font.Design = .default) -> Font {
        .system(size: clampSize(size), weight: weight, design: design)
    }

    static func custom(_ name: String, size: CGFloat) -> Font {
        .custom(name, size: clampSize(size))
    }

    static func uiSystem(ofSize size: CGFloat, weight: UIFont.Weight = .regular) -> UIFont {
        .systemFont(ofSize: clampSize(size), weight: weight)
    }
}

extension View {
    /// Prefer this over raw `.font(.system(size:))` in densify-touched UI.
    func safeSystemFont(size: CGFloat, weight: Font.Weight = .regular, design: Font.Design = .default) -> some View {
        font(SafeUIFont.system(size: size, weight: weight, design: design))
    }

    func safeCustomFont(_ name: String, size: CGFloat) -> some View {
        font(SafeUIFont.custom(name, size: size))
    }

    func safeTracking(_ value: CGFloat) -> some View {
        tracking(SafeUIFont.clampTracking(value))
    }
}
