//
//  TextEffect.swift
//  TextStyleKit
//

import SwiftUI

// MARK: - TextEffect

/// Composable text effects that can be layered on any styled text.
public enum TextEffect: String, CaseIterable, Identifiable, Equatable, Sendable {
    case none
    case threeD
    case glassy
    case neon
    case retro
    case embossed
    case outline
    case gradient
    case typewriter
    case glitch
    case comic
    case shadow3D
    case chrome
    case fire
    case ice
    case vaporwave
    case pixelate
    case stencil
    case letterPress
    case rainbow
    case curve
    case gradientText
    case imageText

    public var id: String { rawValue }

    public var displayName: String {
        switch self {
        case .none: return "None"
        case .threeD: return "3D"
        case .glassy: return "Glassy"
        case .neon: return "Neon"
        case .retro: return "Retro"
        case .embossed: return "Embossed"
        case .outline: return "Outline"
        case .gradient: return "Gradient"
        case .typewriter: return "Typewriter"
        case .glitch: return "Glitch"
        case .comic: return "Comic"
        case .shadow3D: return "Shadow 3D"
        case .chrome: return "Chrome"
        case .fire: return "Fire"
        case .ice: return "Ice"
        case .vaporwave: return "Vaporwave"
        case .pixelate: return "Pixelate"
        case .stencil: return "Stencil"
        case .letterPress: return "Letterpress"
        case .rainbow: return "Rainbow"
        case .curve: return "Curve"
        case .gradientText: return "Gradient Text"
        case .imageText: return "Image Text"
        }
    }
}
