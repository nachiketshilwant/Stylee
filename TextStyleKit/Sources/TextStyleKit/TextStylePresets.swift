//
//  TextStylePresets.swift
//  TextStyleKit
//

import SwiftUI

// MARK: - Built-in Style Presets

/// A catalog of unique default text styles ready to use.
public enum TextStylePreset: String, CaseIterable, Identifiable, Sendable {
    case classic
    case modernClean
    case boldImpact
    case elegantSerif
    case playful
    case techMono
    case handwritten
    case minimal
    case luxury
    case brutalist
    case neonSign
    case newspaper
    case typewriterStyle
    case chalkboard
    case sciFi
    case artDeco
    case graffiti
    case watercolor
    case copperplate
    case digital

    public var id: String { rawValue }

    public var displayName: String {
        switch self {
        case .classic: return "Classic"
        case .modernClean: return "Modern Clean"
        case .boldImpact: return "Bold Impact"
        case .elegantSerif: return "Elegant Serif"
        case .playful: return "Playful"
        case .techMono: return "Tech Mono"
        case .handwritten: return "Handwritten"
        case .minimal: return "Minimal"
        case .luxury: return "Luxury"
        case .brutalist: return "Brutalist"
        case .neonSign: return "Neon Sign"
        case .newspaper: return "Newspaper"
        case .typewriterStyle: return "Typewriter"
        case .chalkboard: return "Chalkboard"
        case .sciFi: return "Sci-Fi"
        case .artDeco: return "Art Deco"
        case .graffiti: return "Graffiti"
        case .watercolor: return "Watercolor"
        case .copperplate: return "Copperplate"
        case .digital: return "Digital"
        }
    }

    public var config: TextStyleConfig {
        switch self {
        case .classic:
            return TextStyleConfig(
                font: .system(size: 20, weight: .regular, design: .serif),
                fontSize: 20,
                fontDesign: .serif,
                foregroundColor: .primary,
                letterSpacing: 0.5
            )
        case .modernClean:
            return TextStyleConfig(
                font: .system(size: 22, weight: .medium, design: .rounded),
                fontSize: 22,
                fontWeight: .medium,
                fontDesign: .rounded,
                foregroundColor: .blue,
                letterSpacing: 1.0
            )
        case .boldImpact:
            return TextStyleConfig(
                font: .system(size: 28, weight: .black, design: .default),
                fontSize: 28,
                fontWeight: .black,
                foregroundColor: .white,
                backgroundColor: .red,
                letterSpacing: 2.0,
                shadow: TextShadowConfig(color: .black.opacity(0.5), radius: 4, x: 2, y: 3)
            )
        case .elegantSerif:
            return TextStyleConfig(
                font: .system(size: 24, weight: .light, design: .serif),
                fontSize: 24,
                fontWeight: .light,
                fontDesign: .serif,
                foregroundColor: Color(red: 0.4, green: 0.3, blue: 0.2),
                letterSpacing: 3.0,
                italic: true
            )
        case .playful:
            return TextStyleConfig(
                font: .system(size: 26, weight: .bold, design: .rounded),
                fontSize: 26,
                fontWeight: .bold,
                fontDesign: .rounded,
                foregroundColor: .orange,
                letterSpacing: 1.5,
                rotation: Angle(degrees: -3),
                scaleEffect: 1.05
            )
        case .techMono:
            return TextStyleConfig(
                font: .system(size: 18, weight: .medium, design: .monospaced),
                fontSize: 18,
                fontWeight: .medium,
                fontDesign: .monospaced,
                foregroundColor: .green,
                backgroundColor: Color(red: 0.1, green: 0.1, blue: 0.1),
                letterSpacing: 2.0
            )
        case .handwritten:
            return TextStyleConfig(
                font: .system(size: 22, weight: .regular, design: .serif),
                fontSize: 22,
                fontDesign: .serif,
                foregroundColor: Color(red: 0.2, green: 0.2, blue: 0.5),
                italic: true,
                rotation: Angle(degrees: -2)
            )
        case .minimal:
            return TextStyleConfig(
                font: .system(size: 16, weight: .thin, design: .default),
                fontSize: 16,
                fontWeight: .thin,
                foregroundColor: .gray,
                letterSpacing: 4.0,
                opacity: 0.8
            )
        case .luxury:
            return TextStyleConfig(
                font: .system(size: 24, weight: .semibold, design: .serif),
                fontSize: 24,
                fontWeight: .semibold,
                fontDesign: .serif,
                foregroundColor: Color(red: 0.85, green: 0.65, blue: 0.13),
                letterSpacing: 5.0,
                shadow: TextShadowConfig(color: Color(red: 0.85, green: 0.65, blue: 0.13).opacity(0.3), radius: 6, x: 0, y: 3)
            )
        case .brutalist:
            return TextStyleConfig(
                font: .system(size: 30, weight: .black, design: .monospaced),
                fontSize: 30,
                fontWeight: .black,
                fontDesign: .monospaced,
                foregroundColor: .black,
                backgroundColor: .yellow,
                letterSpacing: 0,
                underline: true,
                underlineColor: .red
            )
        case .neonSign:
            return TextStyleConfig(
                font: .system(size: 28, weight: .bold, design: .rounded),
                fontSize: 28,
                fontWeight: .bold,
                fontDesign: .rounded,
                foregroundColor: Color(red: 0.0, green: 1.0, blue: 0.8),
                backgroundColor: Color(red: 0.05, green: 0.05, blue: 0.15),
                letterSpacing: 3.0,
                shadow: TextShadowConfig(color: Color(red: 0.0, green: 1.0, blue: 0.8), radius: 12, x: 0, y: 0)
            )
        case .newspaper:
            return TextStyleConfig(
                font: .system(size: 20, weight: .regular, design: .serif),
                fontSize: 20,
                fontDesign: .serif,
                foregroundColor: Color(red: 0.15, green: 0.15, blue: 0.15),
                letterSpacing: 0.3,
                lineSpacing: 6.0
            )
        case .typewriterStyle:
            return TextStyleConfig(
                font: .system(size: 18, weight: .regular, design: .monospaced),
                fontSize: 18,
                fontDesign: .monospaced,
                foregroundColor: Color(red: 0.25, green: 0.2, blue: 0.15),
                letterSpacing: 1.5,
                opacity: 0.85
            )
        case .chalkboard:
            return TextStyleConfig(
                font: .system(size: 24, weight: .medium, design: .rounded),
                fontSize: 24,
                fontWeight: .medium,
                fontDesign: .rounded,
                foregroundColor: .white,
                backgroundColor: Color(red: 0.2, green: 0.35, blue: 0.25),
                letterSpacing: 1.0,
                opacity: 0.9
            )
        case .sciFi:
            return TextStyleConfig(
                font: .system(size: 22, weight: .heavy, design: .monospaced),
                fontSize: 22,
                fontWeight: .heavy,
                fontDesign: .monospaced,
                foregroundColor: Color(red: 0.0, green: 0.8, blue: 1.0),
                letterSpacing: 4.0,
                shadow: TextShadowConfig(color: Color(red: 0.0, green: 0.8, blue: 1.0).opacity(0.6), radius: 8, x: 0, y: 0),
                textCase: .uppercase
            )
        case .artDeco:
            return TextStyleConfig(
                font: .system(size: 26, weight: .bold, design: .serif),
                fontSize: 26,
                fontWeight: .bold,
                fontDesign: .serif,
                foregroundColor: Color(red: 0.85, green: 0.65, blue: 0.13),
                letterSpacing: 6.0,
                textCase: .uppercase
            )
        case .graffiti:
            return TextStyleConfig(
                font: .system(size: 32, weight: .black, design: .rounded),
                fontSize: 32,
                fontWeight: .black,
                fontDesign: .rounded,
                foregroundColor: Color(red: 1.0, green: 0.2, blue: 0.4),
                letterSpacing: 1.0,
                italic: true,
                shadow: TextShadowConfig(color: .black.opacity(0.8), radius: 2, x: 3, y: 3),
                rotation: Angle(degrees: -5),
                scaleEffect: 1.1
            )
        case .watercolor:
            return TextStyleConfig(
                font: .system(size: 26, weight: .light, design: .serif),
                fontSize: 26,
                fontWeight: .light,
                fontDesign: .serif,
                foregroundColor: Color(red: 0.3, green: 0.5, blue: 0.7),
                gradientColors: [
                    Color(red: 0.3, green: 0.5, blue: 0.7),
                    Color(red: 0.6, green: 0.4, blue: 0.7),
                    Color(red: 0.4, green: 0.7, blue: 0.6)
                ],
                letterSpacing: 2.0,
                italic: true,
                opacity: 0.85
            )
        case .copperplate:
            return TextStyleConfig(
                font: .system(size: 20, weight: .semibold, design: .serif),
                fontSize: 20,
                fontWeight: .semibold,
                fontDesign: .serif,
                foregroundColor: Color(red: 0.6, green: 0.45, blue: 0.3),
                letterSpacing: 8.0,
                textCase: .uppercase
            )
        case .digital:
            return TextStyleConfig(
                font: .system(size: 20, weight: .bold, design: .monospaced),
                fontSize: 20,
                fontWeight: .bold,
                fontDesign: .monospaced,
                foregroundColor: Color(red: 0.0, green: 1.0, blue: 0.0),
                backgroundColor: .black,
                letterSpacing: 3.0,
                shadow: TextShadowConfig(color: Color(red: 0.0, green: 1.0, blue: 0.0).opacity(0.5), radius: 4, x: 0, y: 0)
            )
        }
    }
}
