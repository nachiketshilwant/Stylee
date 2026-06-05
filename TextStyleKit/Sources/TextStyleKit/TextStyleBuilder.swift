//
//  TextStyleBuilder.swift
//  TextStyleKit
//

import SwiftUI

// MARK: - TextStyleBuilder

/// Fluent builder for creating custom text styles with full chaining support.
public struct TextStyleBuilder {
    private var config: TextStyleConfig

    public init(from preset: TextStylePreset? = nil) {
        self.config = preset?.config ?? TextStyleConfig()
    }

    public init(config: TextStyleConfig) {
        self.config = config
    }

    public func font(_ font: Font) -> TextStyleBuilder {
        var copy = self; copy.config.font = font; return copy
    }

    public func fontSize(_ size: CGFloat) -> TextStyleBuilder {
        var copy = self
        copy.config.fontSize = size
        copy.config.font = .system(size: size, weight: config.fontWeight, design: config.fontDesign)
        return copy
    }

    public func fontWeight(_ weight: Font.Weight) -> TextStyleBuilder {
        var copy = self
        copy.config.fontWeight = weight
        copy.config.font = .system(size: config.fontSize, weight: weight, design: config.fontDesign)
        return copy
    }

    public func fontDesign(_ design: Font.Design) -> TextStyleBuilder {
        var copy = self
        copy.config.fontDesign = design
        copy.config.font = .system(size: config.fontSize, weight: config.fontWeight, design: design)
        return copy
    }

    public func foregroundColor(_ color: Color) -> TextStyleBuilder {
        var copy = self; copy.config.foregroundColor = color; return copy
    }

    public func backgroundColor(_ color: Color?) -> TextStyleBuilder {
        var copy = self; copy.config.backgroundColor = color; return copy
    }

    public func gradientColors(_ colors: [Color]) -> TextStyleBuilder {
        var copy = self; copy.config.gradientColors = colors; return copy
    }

    public func letterSpacing(_ spacing: CGFloat) -> TextStyleBuilder {
        var copy = self; copy.config.letterSpacing = spacing; return copy
    }

    public func lineSpacing(_ spacing: CGFloat) -> TextStyleBuilder {
        var copy = self; copy.config.lineSpacing = spacing; return copy
    }

    public func kerning(_ value: CGFloat) -> TextStyleBuilder {
        var copy = self; copy.config.kerning = value; return copy
    }

    public func italic(_ value: Bool = true) -> TextStyleBuilder {
        var copy = self; copy.config.italic = value; return copy
    }

    public func underline(_ value: Bool = true, color: Color? = nil) -> TextStyleBuilder {
        var copy = self
        copy.config.underline = value
        copy.config.underlineColor = color
        return copy
    }

    public func strikethrough(_ value: Bool = true, color: Color? = nil) -> TextStyleBuilder {
        var copy = self
        copy.config.strikethrough = value
        copy.config.strikethroughColor = color
        return copy
    }

    public func shadow(color: Color = .black.opacity(0.3), radius: CGFloat = 2, x: CGFloat = 0, y: CGFloat = 2) -> TextStyleBuilder {
        var copy = self
        copy.config.shadow = TextShadowConfig(color: color, radius: radius, x: x, y: y)
        return copy
    }

    public func innerShadow(color: Color = .black.opacity(0.3), radius: CGFloat = 1, x: CGFloat = 0, y: CGFloat = 1) -> TextStyleBuilder {
        var copy = self
        copy.config.innerShadow = TextShadowConfig(color: color, radius: radius, x: x, y: y)
        return copy
    }

    public func opacity(_ value: Double) -> TextStyleBuilder {
        var copy = self; copy.config.opacity = value; return copy
    }

    public func blur(_ value: CGFloat) -> TextStyleBuilder {
        var copy = self; copy.config.blur = value; return copy
    }

    public func rotation(_ angle: Angle) -> TextStyleBuilder {
        var copy = self; copy.config.rotation = angle; return copy
    }

    public func scaleEffect(_ scale: CGFloat) -> TextStyleBuilder {
        var copy = self; copy.config.scaleEffect = scale; return copy
    }

    public func baselineOffset(_ offset: CGFloat) -> TextStyleBuilder {
        var copy = self; copy.config.baselineOffset = offset; return copy
    }

    public func textCase(_ textCase: Text.Case?) -> TextStyleBuilder {
        var copy = self; copy.config.textCase = textCase; return copy
    }

    public func curveDegrees(_ angle: Angle) -> TextStyleBuilder {
        var copy = self; copy.config.curveDegrees = angle; return copy
    }

    public func gradientTextColors(_ colors: [Color], startPoint: UnitPoint = .leading, endPoint: UnitPoint = .trailing) -> TextStyleBuilder {
        var copy = self
        copy.config.gradientTextColors = colors
        copy.config.gradientTextStartPoint = startPoint
        copy.config.gradientTextEndPoint = endPoint
        return copy
    }

    public func textImageName(_ name: String) -> TextStyleBuilder {
        var copy = self; copy.config.textImageName = name; return copy
    }

    public func build() -> TextStyleConfig {
        config
    }
}
