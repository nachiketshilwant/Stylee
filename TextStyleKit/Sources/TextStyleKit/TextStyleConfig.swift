//
//  TextStyleConfig.swift
//  TextStyleKit
//

import SwiftUI

// MARK: - TextStyleConfig

/// Core configuration for a text style: font, colors, spacing, shadow, and transforms.
public struct TextStyleConfig: Equatable, Sendable {
    public var font: Font
    public var fontSize: CGFloat
    public var fontWeight: Font.Weight
    public var fontDesign: Font.Design
    public var foregroundColor: Color
    public var backgroundColor: Color?
    public var gradientColors: [Color]?
    public var letterSpacing: CGFloat
    public var lineSpacing: CGFloat
    public var kerning: CGFloat
    public var italic: Bool
    public var underline: Bool
    public var underlineColor: Color?
    public var strikethrough: Bool
    public var strikethroughColor: Color?
    public var shadow: TextShadowConfig?
    public var innerShadow: TextShadowConfig?
    public var opacity: Double
    public var blur: CGFloat
    public var rotation: Angle
    public var scaleEffect: CGFloat
    public var baselineOffset: CGFloat
    public var textCase: Text.Case?
    public var curveDegrees: Angle
    public var gradientTextColors: [Color]?
    public var gradientTextStartPoint: UnitPoint
    public var gradientTextEndPoint: UnitPoint
    public var textImageName: String?

    public init(
        font: Font = .body,
        fontSize: CGFloat = 17,
        fontWeight: Font.Weight = .regular,
        fontDesign: Font.Design = .default,
        foregroundColor: Color = .primary,
        backgroundColor: Color? = nil,
        gradientColors: [Color]? = nil,
        letterSpacing: CGFloat = 0,
        lineSpacing: CGFloat = 0,
        kerning: CGFloat = 0,
        italic: Bool = false,
        underline: Bool = false,
        underlineColor: Color? = nil,
        strikethrough: Bool = false,
        strikethroughColor: Color? = nil,
        shadow: TextShadowConfig? = nil,
        innerShadow: TextShadowConfig? = nil,
        opacity: Double = 1.0,
        blur: CGFloat = 0,
        rotation: Angle = .zero,
        scaleEffect: CGFloat = 1.0,
        baselineOffset: CGFloat = 0,
        textCase: Text.Case? = nil,
        curveDegrees: Angle = Angle(degrees: 180),
        gradientTextColors: [Color]? = nil,
        gradientTextStartPoint: UnitPoint = .leading,
        gradientTextEndPoint: UnitPoint = .trailing,
        textImageName: String? = nil
    ) {
        self.font = font
        self.fontSize = fontSize
        self.fontWeight = fontWeight
        self.fontDesign = fontDesign
        self.foregroundColor = foregroundColor
        self.backgroundColor = backgroundColor
        self.gradientColors = gradientColors
        self.letterSpacing = letterSpacing
        self.lineSpacing = lineSpacing
        self.kerning = kerning
        self.italic = italic
        self.underline = underline
        self.underlineColor = underlineColor
        self.strikethrough = strikethrough
        self.strikethroughColor = strikethroughColor
        self.shadow = shadow
        self.innerShadow = innerShadow
        self.opacity = opacity
        self.blur = blur
        self.rotation = rotation
        self.scaleEffect = scaleEffect
        self.baselineOffset = baselineOffset
        self.textCase = textCase
        self.curveDegrees = curveDegrees
        self.gradientTextColors = gradientTextColors
        self.gradientTextStartPoint = gradientTextStartPoint
        self.gradientTextEndPoint = gradientTextEndPoint
        self.textImageName = textImageName
    }
}

// MARK: - TextShadowConfig

public struct TextShadowConfig: Equatable, Sendable {
    public var color: Color
    public var radius: CGFloat
    public var x: CGFloat
    public var y: CGFloat

    public init(color: Color = .black.opacity(0.3), radius: CGFloat = 2, x: CGFloat = 0, y: CGFloat = 2) {
        self.color = color
        self.radius = radius
        self.x = x
        self.y = y
    }
}
