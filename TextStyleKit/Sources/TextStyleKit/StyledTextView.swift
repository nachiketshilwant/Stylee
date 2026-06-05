//
//  StyledTextView.swift
//  TextStyleKit
//

import SwiftUI

// MARK: - StyledText

/// The main view that renders text with a given style config and composable effects.
public struct StyledText: View {
    public let text: String
    public let config: TextStyleConfig
    public let effects: Set<TextEffect>

    public init(_ text: String, config: TextStyleConfig, effect: TextEffect = .none) {
        self.text = text
        self.config = config
        self.effects = effect == .none ? [] : [effect]
    }

    public init(_ text: String, preset: TextStylePreset, effect: TextEffect = .none) {
        self.text = text
        self.config = preset.config
        self.effects = effect == .none ? [] : [effect]
    }

    public init(_ text: String, config: TextStyleConfig, effects: Set<TextEffect>) {
        self.text = text
        self.config = config
        self.effects = effects.subtracting([.none])
    }

    public init(_ text: String, preset: TextStylePreset, effects: Set<TextEffect>) {
        self.text = text
        self.config = preset.config
        self.effects = effects.subtracting([.none])
    }

    public var body: some View {
        composedView
    }

    // MARK: - Effect Composition

    @ViewBuilder
    private var composedView: some View {
        let hasCurve = effects.contains(.curve)
        let hasTypewriter = effects.contains(.typewriter)
        let visualEffects = effects.subtracting([.none, .curve, .typewriter]).sorted(by: { $0.rawValue < $1.rawValue })

        if visualEffects.isEmpty {
            // Layout-only or no effects
            if hasCurve {
                CurvedText(text: text, config: config)
            } else if hasTypewriter {
                TypewriterText(text: text, config: config)
            } else {
                baseText
            }
        } else if visualEffects.count == 1 && !hasCurve && !hasTypewriter {
            // Single visual effect — use full standalone rendering
            singleEffectView(visualEffects[0])
        } else {
            // Multiple effects or visual + layout combo — compose them
            if hasCurve {
                applyAllVisualModifiers(CurvedText(text: text, config: config), effects: visualEffects)
            } else if hasTypewriter {
                applyAllVisualModifiers(TypewriterText(text: text, config: config), effects: visualEffects)
            } else {
                // First visual effect renders fully, rest layer their modifiers on top
                applyAllVisualModifiers(singleEffectContent(visualEffects[0]), effects: Array(visualEffects.dropFirst()))
            }
        }
    }

    // MARK: - Layered Visual Modifiers

    private func applyAllVisualModifiers<V: View>(_ content: V, effects: [TextEffect]) -> some View {
        var result = AnyView(content)
        for effect in effects {
            result = applyVisualModifier(result, for: effect)
        }
        return result
    }

    private func applyVisualModifier<V: View>(_ content: V, for effect: TextEffect) -> AnyView {
        switch effect {
        case .neon:
            return AnyView(content
                .shadow(color: config.foregroundColor.opacity(0.9), radius: 4, x: 0, y: 0)
                .shadow(color: config.foregroundColor.opacity(0.6), radius: 12, x: 0, y: 0)
                .shadow(color: config.foregroundColor.opacity(0.3), radius: 24, x: 0, y: 0))
        case .glassy:
            return AnyView(content
                .shadow(color: config.foregroundColor.opacity(0.2), radius: 8, x: 0, y: 5)
                .shadow(color: .white.opacity(0.25), radius: 1, x: -0.5, y: -1))
        case .threeD, .shadow3D:
            return AnyView(content
                .shadow(color: .black.opacity(0.25), radius: 2, x: 3, y: 3)
                .shadow(color: .black.opacity(0.15), radius: 4, x: 6, y: 6))
        case .comic:
            return AnyView(content
                .shadow(color: .black.opacity(0.6), radius: 0, x: 3, y: 3))
        case .chrome:
            return AnyView(content
                .shadow(color: .black.opacity(0.3), radius: 3, x: 1, y: 3))
        case .fire:
            return AnyView(content
                .shadow(color: Color(red: 1.0, green: 0.2, blue: 0.0).opacity(0.5), radius: 6, x: 0, y: 2)
                .shadow(color: Color(red: 1.0, green: 0.5, blue: 0.0).opacity(0.3), radius: 12, x: 0, y: -3))
        case .ice:
            return AnyView(content
                .shadow(color: Color(red: 0.4, green: 0.75, blue: 1.0).opacity(0.35), radius: 5, x: 0, y: 2)
                .shadow(color: .white.opacity(0.4), radius: 1, x: -0.5, y: -0.5))
        case .vaporwave:
            return AnyView(content
                .shadow(color: Color(red: 1.0, green: 0.0, blue: 0.6).opacity(0.35), radius: 6, x: 0, y: 0)
                .shadow(color: Color(red: 0.3, green: 0.1, blue: 1.0).opacity(0.25), radius: 14, x: 0, y: 0))
        case .rainbow:
            return AnyView(content
                .shadow(color: .red.opacity(0.15), radius: 3, x: -2, y: 0)
                .shadow(color: .purple.opacity(0.15), radius: 3, x: 2, y: 0))
        case .embossed:
            return AnyView(content
                .shadow(color: .white.opacity(0.4), radius: 0, x: -1, y: -1)
                .shadow(color: .black.opacity(0.2), radius: 0, x: 1, y: 1))
        case .retro:
            return AnyView(content
                .shadow(color: Color(red: 0.0, green: 0.85, blue: 0.95).opacity(0.3), radius: 2, x: -2, y: 1)
                .shadow(color: Color(red: 0.95, green: 0.0, blue: 0.5).opacity(0.3), radius: 2, x: 1, y: -1))
        case .letterPress:
            return AnyView(content
                .shadow(color: .white.opacity(0.4), radius: 0, x: 0, y: 1.5)
                .shadow(color: .black.opacity(0.1), radius: 0.5, x: 0.3, y: 0.3))
        case .gradient:
            return AnyView(content
                .shadow(color: .purple.opacity(0.25), radius: 4, x: 0, y: 2))
        case .glitch:
            return AnyView(content
                .shadow(color: .red.opacity(0.4), radius: 2, x: -4, y: 1)
                .shadow(color: .blue.opacity(0.4), radius: 2, x: 3, y: -1))
        case .outline:
            return AnyView(content
                .shadow(color: config.foregroundColor.opacity(0.5), radius: 1, x: 0, y: 0))
        case .pixelate:
            return AnyView(content
                .shadow(color: .black.opacity(0.4), radius: 0, x: 3, y: 3))
        case .stencil:
            return AnyView(content
                .shadow(color: config.foregroundColor.opacity(0.15), radius: 2, x: 0, y: 0))
        case .gradientText:
            return AnyView(content
                .shadow(color: (config.gradientTextColors?.first ?? .blue).opacity(0.2), radius: 4, x: 0, y: 2))
        case .imageText:
            return AnyView(content
                .shadow(color: .black.opacity(0.2), radius: 3, x: 1, y: 2))
        default:
            return AnyView(content)
        }
    }

    // MARK: - Single Effect Full Rendering (standalone)

    @ViewBuilder
    private func singleEffectContent(_ effect: TextEffect) -> some View {
        singleEffectView(effect)
    }

    @ViewBuilder
    private func singleEffectView(_ effect: TextEffect) -> some View {
        switch effect {
        case .none:       baseText
        case .threeD:     threeDEffect
        case .glassy:     glassyEffect
        case .neon:       neonEffect
        case .retro:      retroEffect
        case .embossed:   embossedEffect
        case .outline:    outlineEffect
        case .gradient:   gradientEffect
        case .typewriter: TypewriterText(text: text, config: config)
        case .glitch:     glitchEffect
        case .comic:      comicEffect
        case .shadow3D:   shadow3DEffect
        case .chrome:     chromeEffect
        case .fire:       fireEffect
        case .ice:        iceEffect
        case .vaporwave:  vaporwaveEffect
        case .pixelate:   pixelateEffect
        case .stencil:    stencilEffect
        case .letterPress: letterPressEffect
        case .rainbow:    rainbowEffect
        case .curve:      CurvedText(text: text, config: config)
        case .gradientText: gradientTextEffect
        case .imageText:  imageTextEffect
        }
    }

    // MARK: - Base Text

    private var baseText: some View {
        styledText
            .ifLet(config.shadow) { view, shadow in
                view.shadow(color: shadow.color, radius: shadow.radius, x: shadow.x, y: shadow.y)
            }
            .ifLet(config.backgroundColor) { view, bg in
                view.padding(.horizontal, 8).padding(.vertical, 4).background(bg)
            }
            .opacity(config.opacity)
            .blur(radius: config.blur)
            .rotationEffect(config.rotation)
            .scaleEffect(config.scaleEffect)
    }

    private var styledText: some View {
        Text(text)
            .font(config.font)
            .tracking(config.letterSpacing)
            .kerning(config.kerning)
            .lineSpacing(config.lineSpacing)
            .foregroundColor(config.foregroundColor)
            .italic(config.italic)
            .underline(config.underline, color: config.underlineColor)
            .strikethrough(config.strikethrough, color: config.strikethroughColor)
            .baselineOffset(config.baselineOffset)
            .ifLet(config.textCase) { view, tc in
                view.textCase(tc)
            }
    }

    // Rich text with gradient support
    private var richText: some View {
        Group {
            if let colors = config.gradientColors, colors.count >= 2 {
                styledText
                    .foregroundStyle(
                        LinearGradient(colors: colors, startPoint: .leading, endPoint: .trailing)
                    )
            } else {
                styledText
            }
        }
    }

    // MARK: - 3D Effect

    private var threeDEffect: some View {
        let depth = 10
        return ZStack {
            // Ground shadow — wide, flat, blurred
            styledText
                .foregroundColor(.black.opacity(0.12))
                .scaleEffect(x: 1.05, y: 0.25)
                .offset(y: config.fontSize * 0.5)
                .blur(radius: 4)

            // Extrusion layers — dark at bottom, blending to face color
            ForEach((0..<depth).reversed(), id: \.self) { i in
                let t = CGFloat(i) / CGFloat(depth)
                styledText
                    .foregroundColor(
                        Color(
                            red: 0.15 + t * 0.15,
                            green: 0.12 + t * 0.12,
                            blue: 0.1 + t * 0.1
                        ).opacity(1.0 - t * 0.3)
                    )
                    .offset(x: CGFloat(i) * 0.5, y: CGFloat(i) * 0.9)
            }

            // Top face — main text
            styledText
                .shadow(color: .white.opacity(0.15), radius: 0, x: -0.5, y: -0.5)
        }
        .ifLet(config.backgroundColor) { view, bg in
            view.padding(.horizontal, 10).padding(.vertical, 6).background(bg)
        }
        .scaleEffect(config.scaleEffect)
        .rotationEffect(config.rotation)
    }

    // MARK: - Glassy Effect

    private var glassyEffect: some View {
        ZStack {
            // Soft diffuse backdrop
            styledText
                .foregroundColor(config.foregroundColor.opacity(0.35))
                .blur(radius: 2)

            // Main glass body with refraction bands
            styledText
                .foregroundStyle(
                    LinearGradient(
                        stops: [
                            .init(color: config.foregroundColor.opacity(0.9), location: 0.0),
                            .init(color: config.foregroundColor.opacity(0.4), location: 0.25),
                            .init(color: .white.opacity(0.85), location: 0.45),
                            .init(color: config.foregroundColor.opacity(0.55), location: 0.6),
                            .init(color: config.foregroundColor.opacity(0.75), location: 0.8),
                            .init(color: config.foregroundColor.opacity(0.9), location: 1.0)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )

            // Specular highlight — sharp top-edge reflection
            styledText
                .foregroundStyle(
                    LinearGradient(
                        stops: [
                            .init(color: .white.opacity(0.7), location: 0.0),
                            .init(color: .white.opacity(0.3), location: 0.3),
                            .init(color: .clear, location: 0.5)
                        ],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .offset(y: -0.5)
        }
        .shadow(color: config.foregroundColor.opacity(0.2), radius: 8, x: 0, y: 5)
        .shadow(color: .white.opacity(0.25), radius: 1, x: -0.5, y: -1)
        .scaleEffect(config.scaleEffect)
        .rotationEffect(config.rotation)
    }

    // MARK: - Neon Effect

    private var neonEffect: some View {
        ZStack {
            // Wide outer bloom
            styledText
                .foregroundColor(config.foregroundColor.opacity(0.15))
                .blur(radius: 20)

            // Mid halo
            styledText
                .foregroundColor(config.foregroundColor.opacity(0.4))
                .blur(radius: 10)

            // Tube glow — colored with layered shadows
            styledText
                .foregroundColor(config.foregroundColor)
                .shadow(color: config.foregroundColor.opacity(0.9), radius: 4, x: 0, y: 0)
                .shadow(color: config.foregroundColor.opacity(0.6), radius: 12, x: 0, y: 0)
                .shadow(color: config.foregroundColor.opacity(0.3), radius: 24, x: 0, y: 0)

            // Hot white core
            styledText
                .foregroundColor(.white)
                .shadow(color: .white.opacity(0.6), radius: 1, x: 0, y: 0)
        }
        .ifLet(config.backgroundColor) { view, bg in
            view.padding(.horizontal, 12).padding(.vertical, 8).background(bg)
        }
        .scaleEffect(config.scaleEffect)
        .rotationEffect(config.rotation)
    }

    // MARK: - Retro Effect (CMYK misregistration)

    private var retroEffect: some View {
        ZStack {
            // Yellow plate — furthest offset
            styledText
                .foregroundColor(Color(red: 1.0, green: 0.95, blue: 0.0).opacity(0.45))
                .offset(x: 2.5, y: 2.5)
            // Cyan plate
            styledText
                .foregroundColor(Color(red: 0.0, green: 0.85, blue: 0.95).opacity(0.4))
                .offset(x: -1.8, y: 1.5)
            // Magenta plate
            styledText
                .foregroundColor(Color(red: 0.95, green: 0.0, blue: 0.5).opacity(0.4))
                .offset(x: 1.2, y: -1.2)
            // Key (black) plate — sharpest
            styledText
                .foregroundColor(config.foregroundColor)
        }
        .ifLet(config.backgroundColor) { view, bg in
            view.padding(.horizontal, 8).padding(.vertical, 4).background(bg)
        }
        .scaleEffect(config.scaleEffect)
        .rotationEffect(config.rotation)
    }

    // MARK: - Embossed Effect

    private var embossedEffect: some View {
        ZStack {
            // Light source from top-left → bottom-right highlight
            styledText
                .foregroundColor(.white.opacity(0.6))
                .offset(x: -1, y: -1)

            // Opposite shadow
            styledText
                .foregroundColor(.black.opacity(0.3))
                .offset(x: 1, y: 1)

            // Secondary highlight for depth
            styledText
                .foregroundColor(.white.opacity(0.2))
                .offset(x: -0.5, y: -0.5)
                .blur(radius: 0.5)

            // Face
            styledText
                .foregroundColor(config.foregroundColor.opacity(0.85))
        }
        .ifLet(config.backgroundColor) { view, bg in
            view.padding(.horizontal, 8).padding(.vertical, 4).background(bg)
        }
        .scaleEffect(config.scaleEffect)
        .rotationEffect(config.rotation)
    }

    // MARK: - Outline Effect (16-point smooth stroke)

    private var outlineEffect: some View {
        let d: CGFloat = 1.8
        let steps = 16
        return ZStack {
            // Smooth circular outline via 16 evenly-spaced offsets
            ForEach(0..<steps, id: \.self) { i in
                let angle = CGFloat(i) / CGFloat(steps) * 2 * .pi
                styledText
                    .foregroundColor(config.foregroundColor)
                    .offset(x: cos(angle) * d, y: sin(angle) * d)
            }
            // Fill — contrasting center
            styledText
                .foregroundColor(config.backgroundColor ?? .white)
        }
        .scaleEffect(config.scaleEffect)
        .rotationEffect(config.rotation)
    }

    // MARK: - Gradient Effect

    private var gradientEffect: some View {
        ZStack {
            // Soft glow behind
            styledText
                .foregroundStyle(
                    AngularGradient(
                        colors: [.purple, .blue, .cyan, .green, .yellow, .orange, .red, .purple],
                        center: .center
                    )
                )
                .blur(radius: 3)
                .opacity(0.4)

            // Crisp gradient text
            styledText
                .foregroundStyle(
                    AngularGradient(
                        colors: [.purple, .blue, .cyan, .green, .yellow, .orange, .red, .purple],
                        center: .center
                    )
                )
        }
        .shadow(color: .purple.opacity(0.25), radius: 4, x: 0, y: 2)
        .scaleEffect(config.scaleEffect)
        .rotationEffect(config.rotation)
    }

    // MARK: - Glitch Effect (asymmetric RGB split + scan artifacts)

    private var glitchEffect: some View {
        ZStack {
            // Red channel — large horizontal shift
            styledText
                .foregroundColor(.red.opacity(0.55))
                .offset(x: -4, y: 1)

            // Blue channel — opposite direction
            styledText
                .foregroundColor(.blue.opacity(0.5))
                .offset(x: 3, y: -1.5)

            // Green channel — slight vertical
            styledText
                .foregroundColor(.green.opacity(0.35))
                .offset(x: 1, y: 2.5)

            // Scan line artifact — thin displaced slice
            styledText
                .foregroundColor(config.foregroundColor.opacity(0.3))
                .offset(x: -6, y: 0)
                .mask(
                    Rectangle()
                        .frame(height: config.fontSize * 0.15)
                        .offset(y: config.fontSize * 0.1)
                )

            // Base text
            styledText
                .foregroundColor(config.foregroundColor)
        }
        .ifLet(config.backgroundColor) { view, bg in
            view.padding(.horizontal, 8).padding(.vertical, 4).background(bg)
        }
        .scaleEffect(config.scaleEffect)
        .rotationEffect(config.rotation)
    }

    // MARK: - Comic Effect (bold outline + halftone shadow)

    private var comicEffect: some View {
        let d: CGFloat = 2.5
        let steps = 12
        return ZStack {
            // Halftone-style shadow area
            styledText
                .foregroundColor(.black.opacity(0.15))
                .offset(x: 5, y: 5)
                .blur(radius: 1)

            // Thick outline via circular sampling
            ForEach(0..<steps, id: \.self) { i in
                let angle = CGFloat(i) / CGFloat(steps) * 2 * .pi
                styledText
                    .foregroundColor(.black)
                    .offset(x: cos(angle) * d, y: sin(angle) * d)
            }

            // Flat-color fill
            styledText
                .foregroundColor(config.foregroundColor)
        }
        // Hard drop shadow (no blur = comic feel)
        .shadow(color: .black.opacity(0.6), radius: 0, x: 3, y: 3)
        .ifLet(config.backgroundColor) { view, bg in
            view.padding(.horizontal, 10).padding(.vertical, 6).background(bg)
        }
        .scaleEffect(config.scaleEffect)
        .rotationEffect(config.rotation)
    }

    // MARK: - Shadow 3D (directional long cast shadow with fade)

    private var shadow3DEffect: some View {
        let layers = 25
        return ZStack {
            ForEach((0..<layers).reversed(), id: \.self) { i in
                let t = CGFloat(i) / CGFloat(layers)
                // Opacity fades out with distance for natural falloff
                let layerOpacity = 0.25 * (1.0 - t * 0.7)
                styledText
                    .foregroundColor(Color.black.opacity(layerOpacity))
                    .offset(x: CGFloat(i) * 1.0, y: CGFloat(i) * 1.0)
            }
            // Main text on top
            styledText
                .foregroundColor(config.foregroundColor)
                .shadow(color: .white.opacity(0.1), radius: 0, x: -0.5, y: -0.5)
        }
        .ifLet(config.backgroundColor) { view, bg in
            view.padding(.horizontal, 10).padding(.vertical, 6).background(bg)
        }
        .scaleEffect(config.scaleEffect)
        .rotationEffect(config.rotation)
    }

    // MARK: - Chrome Effect (metallic with edge highlights)

    private var chromeEffect: some View {
        ZStack {
            // Soft reflection on surface below
            styledText
                .foregroundColor(.gray.opacity(0.25))
                .blur(radius: 2.5)
                .offset(y: 3)

            // Metallic body — many gradient bands for realism
            styledText
                .foregroundStyle(
                    LinearGradient(
                        stops: [
                            .init(color: Color(red: 0.75, green: 0.75, blue: 0.8), location: 0.0),
                            .init(color: Color(red: 0.95, green: 0.95, blue: 1.0), location: 0.15),
                            .init(color: Color(red: 0.55, green: 0.55, blue: 0.6), location: 0.3),
                            .init(color: Color(red: 0.9, green: 0.9, blue: 0.95), location: 0.45),
                            .init(color: Color(red: 0.5, green: 0.5, blue: 0.55), location: 0.6),
                            .init(color: Color(red: 0.85, green: 0.85, blue: 0.9), location: 0.75),
                            .init(color: Color(red: 0.6, green: 0.6, blue: 0.65), location: 0.9),
                            .init(color: Color(red: 0.8, green: 0.8, blue: 0.85), location: 1.0)
                        ],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )

            // Top edge highlight
            styledText
                .foregroundStyle(
                    LinearGradient(
                        stops: [
                            .init(color: .white.opacity(0.5), location: 0.0),
                            .init(color: .clear, location: 0.2)
                        ],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
        }
        .shadow(color: .black.opacity(0.3), radius: 3, x: 1, y: 3)
        .scaleEffect(config.scaleEffect)
        .rotationEffect(config.rotation)
    }

    // MARK: - Fire Effect (multi-layered flame)

    private var fireEffect: some View {
        ZStack {
            // Ember glow — wide diffuse warm light
            styledText
                .foregroundColor(Color(red: 1.0, green: 0.3, blue: 0.0).opacity(0.2))
                .blur(radius: 12)
                .offset(y: -3)

            // Outer flame envelope
            styledText
                .foregroundStyle(
                    LinearGradient(
                        stops: [
                            .init(color: Color(red: 0.8, green: 0.0, blue: 0.0), location: 0.0),
                            .init(color: Color(red: 1.0, green: 0.3, blue: 0.0), location: 0.3),
                            .init(color: Color(red: 1.0, green: 0.6, blue: 0.0), location: 0.6),
                            .init(color: Color(red: 1.0, green: 0.85, blue: 0.2), location: 0.85),
                            .init(color: Color(red: 1.0, green: 1.0, blue: 0.4), location: 1.0)
                        ],
                        startPoint: .bottom,
                        endPoint: .top
                    )
                )
                .shadow(color: Color(red: 1.0, green: 0.2, blue: 0.0).opacity(0.5), radius: 6, x: 0, y: 2)
                .shadow(color: Color(red: 1.0, green: 0.5, blue: 0.0).opacity(0.3), radius: 12, x: 0, y: -3)

            // Inner hot core
            styledText
                .foregroundStyle(
                    LinearGradient(
                        stops: [
                            .init(color: .yellow.opacity(0.6), location: 0.0),
                            .init(color: .white.opacity(0.5), location: 0.5),
                            .init(color: .clear, location: 1.0)
                        ],
                        startPoint: .bottom,
                        endPoint: .top
                    )
                )

            // Tip highlight — bright yellow-white flicker
            styledText
                .foregroundColor(.white.opacity(0.15))
                .offset(y: -2)
                .blur(radius: 1)
        }
        .scaleEffect(config.scaleEffect)
        .rotationEffect(config.rotation)
    }

    // MARK: - Ice Effect (crystalline frost)

    private var iceEffect: some View {
        ZStack {
            // Frost aura — cold ambient glow
            styledText
                .foregroundColor(Color(red: 0.6, green: 0.85, blue: 1.0).opacity(0.25))
                .blur(radius: 8)

            // Ice body — multi-band crystal facets
            styledText
                .foregroundStyle(
                    LinearGradient(
                        stops: [
                            .init(color: Color(red: 0.8, green: 0.93, blue: 1.0), location: 0.0),
                            .init(color: Color(red: 0.55, green: 0.8, blue: 0.95), location: 0.2),
                            .init(color: .white.opacity(0.95), location: 0.4),
                            .init(color: Color(red: 0.45, green: 0.7, blue: 0.9), location: 0.55),
                            .init(color: .white.opacity(0.8), location: 0.7),
                            .init(color: Color(red: 0.6, green: 0.85, blue: 0.95), location: 0.85),
                            .init(color: Color(red: 0.75, green: 0.92, blue: 1.0), location: 1.0)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )

            // Specular glint
            styledText
                .foregroundStyle(
                    LinearGradient(
                        stops: [
                            .init(color: .white.opacity(0.5), location: 0.0),
                            .init(color: .clear, location: 0.25)
                        ],
                        startPoint: .topLeading,
                        endPoint: .center
                    )
                )
        }
        .shadow(color: Color(red: 0.4, green: 0.75, blue: 1.0).opacity(0.35), radius: 5, x: 0, y: 2)
        .shadow(color: .white.opacity(0.4), radius: 1, x: -0.5, y: -0.5)
        .scaleEffect(config.scaleEffect)
        .rotationEffect(config.rotation)
    }

    // MARK: - Vaporwave Effect (synthwave aesthetic)

    private var vaporwaveEffect: some View {
        ZStack {
            // Wide ambient glow
            styledText
                .foregroundColor(Color(red: 1.0, green: 0.0, blue: 0.6).opacity(0.2))
                .blur(radius: 12)

            // Neon body gradient
            styledText
                .foregroundStyle(
                    LinearGradient(
                        stops: [
                            .init(color: Color(red: 1.0, green: 0.3, blue: 0.7), location: 0.0),
                            .init(color: Color(red: 0.7, green: 0.2, blue: 1.0), location: 0.4),
                            .init(color: Color(red: 0.3, green: 0.2, blue: 1.0), location: 0.65),
                            .init(color: Color(red: 0.0, green: 0.7, blue: 1.0), location: 1.0)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .shadow(color: Color(red: 1.0, green: 0.0, blue: 0.6).opacity(0.35), radius: 6, x: 0, y: 0)
                .shadow(color: Color(red: 0.3, green: 0.1, blue: 1.0).opacity(0.25), radius: 14, x: 0, y: 0)

            // Hot-pink edge highlight
            styledText
                .foregroundColor(Color(red: 1.0, green: 0.5, blue: 0.8).opacity(0.15))
                .blur(radius: 1)
                .offset(y: -1)
        }
        .scaleEffect(config.scaleEffect)
        .rotationEffect(config.rotation)
    }

    // MARK: - Pixelate Effect (8-bit block style)

    private var pixelateEffect: some View {
        ZStack {
            // Block shadow — stepped, hard-edged for pixel art feel
            styledText
                .foregroundColor(.black.opacity(0.4))
                .offset(x: 3, y: 3)
            styledText
                .foregroundColor(.black.opacity(0.2))
                .offset(x: 2, y: 2)

            // Highlight edge
            styledText
                .foregroundColor(.white.opacity(0.2))
                .offset(x: -1, y: -1)

            // Main pixel text
            styledText
                .foregroundColor(config.foregroundColor)
        }
        .font(.system(size: config.fontSize, weight: .black, design: .monospaced))
        .tracking(config.fontSize * 0.12)
        .ifLet(config.backgroundColor) { view, bg in
            view.padding(.horizontal, 8).padding(.vertical, 4).background(bg)
        }
        .scaleEffect(config.scaleEffect)
        .rotationEffect(config.rotation)
    }

    // MARK: - Stencil Effect (spray-painted military stencil)

    private var stencilEffect: some View {
        ZStack {
            // Spray overshoot — soft bleed around edges
            styledText
                .foregroundColor(config.foregroundColor.opacity(0.1))
                .blur(radius: 2)

            // Mid spray layer
            styledText
                .foregroundColor(config.foregroundColor.opacity(0.2))
                .blur(radius: 0.8)

            // Crisp stencil face with subtle vertical gradient fade
            styledText
                .foregroundStyle(
                    LinearGradient(
                        stops: [
                            .init(color: config.foregroundColor, location: 0.0),
                            .init(color: config.foregroundColor.opacity(0.85), location: 0.6),
                            .init(color: config.foregroundColor.opacity(0.65), location: 1.0)
                        ],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
        }
        .font(.system(size: config.fontSize, weight: .black, design: .monospaced))
        .tracking(config.fontSize * 0.25)
        .ifLet(config.backgroundColor) { view, bg in
            view.padding(.horizontal, 12).padding(.vertical, 6).background(bg)
        }
        .scaleEffect(config.scaleEffect)
        .rotationEffect(config.rotation)
    }

    // MARK: - Letterpress Effect (debossed into paper)

    private var letterPressEffect: some View {
        ZStack {
            // Paper pushed down — light comes from above, shadow below letter
            styledText
                .foregroundColor(.white.opacity(0.55))
                .offset(x: 0, y: 1.5)

            // Ink sits in the recess — slightly darker and muted
            styledText
                .foregroundColor(config.foregroundColor.opacity(0.55))

            // Top edge catches light — subtle bright line above
            styledText
                .foregroundColor(.black.opacity(0.12))
                .offset(x: 0, y: -0.8)

            // Inner shadow for depth
            styledText
                .foregroundColor(.black.opacity(0.06))
                .blur(radius: 0.5)
                .offset(x: 0.3, y: 0.3)
        }
        .ifLet(config.backgroundColor) { view, bg in
            view.padding(.horizontal, 8).padding(.vertical, 4).background(bg)
        }
        .scaleEffect(config.scaleEffect)
        .rotationEffect(config.rotation)
    }

    // MARK: - Rainbow Effect

    private var rainbowEffect: some View {
        ZStack {
            // Soft spectrum glow behind
            styledText
                .foregroundStyle(
                    LinearGradient(
                        colors: [.red, .orange, .yellow, .green, .cyan, .blue, .indigo, .purple],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
                .blur(radius: 4)
                .opacity(0.3)

            // Crisp rainbow text
            styledText
                .foregroundStyle(
                    LinearGradient(
                        colors: [.red, .orange, .yellow, .green, .cyan, .blue, .indigo, .purple],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
        }
        .shadow(color: .red.opacity(0.15), radius: 3, x: -2, y: 0)
        .shadow(color: .purple.opacity(0.15), radius: 3, x: 2, y: 0)
        .scaleEffect(config.scaleEffect)
        .rotationEffect(config.rotation)
    }

    // MARK: - Gradient Text Effect (customizable gradient fill)

    private var gradientTextEffect: some View {
        let colors = config.gradientTextColors ?? [.blue, .purple, .pink]
        return ZStack {
            // Soft glow behind
            styledText
                .foregroundStyle(
                    LinearGradient(
                        colors: colors,
                        startPoint: config.gradientTextStartPoint,
                        endPoint: config.gradientTextEndPoint
                    )
                )
                .blur(radius: 3)
                .opacity(0.35)

            // Crisp gradient text
            styledText
                .foregroundStyle(
                    LinearGradient(
                        colors: colors,
                        startPoint: config.gradientTextStartPoint,
                        endPoint: config.gradientTextEndPoint
                    )
                )
        }
        .shadow(color: (colors.first ?? .blue).opacity(0.2), radius: 4, x: 0, y: 2)
        .scaleEffect(config.scaleEffect)
        .rotationEffect(config.rotation)
    }

    // MARK: - Image Text Effect (text filled with image pattern)

    private var imageTextEffect: some View {
        let imageName = config.textImageName ?? ""
        return ZStack {
            // Soft shadow behind
            styledText
                .foregroundColor(.black.opacity(0.15))
                .blur(radius: 3)
                .offset(y: 2)

            // Text clipped to image
            styledText
                .foregroundColor(.clear)
                .overlay(
                    Group {
                        if let uiImage = UIImage(named: imageName) {
                            Image(uiImage: uiImage)
                                .resizable()
                                .scaledToFill()
                        } else {
                            // Fallback gradient if image not found
                            LinearGradient(
                                colors: [.orange, .pink, .purple],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        }
                    }
                    .mask(
                        styledText
                    )
                )
        }
        .shadow(color: .black.opacity(0.2), radius: 3, x: 1, y: 2)
        .scaleEffect(config.scaleEffect)
        .rotationEffect(config.rotation)
    }

}

// MARK: - Curved Text Effect

public struct CurvedText: View {
    public let text: String
    public let config: TextStyleConfig

    public init(text: String, config: TextStyleConfig) {
        self.text = text
        self.config = config
    }

    private var characters: [String] {
        text.map { String($0) }
    }

    public var body: some View {
        let totalAngle = config.curveDegrees.radians
        let charCount = characters.count
        guard charCount > 0 else { return AnyView(EmptyView()) }

        // Approximate total text width based on fontSize (≈0.55 per char)
        let textWidth: CGFloat = config.fontSize * CGFloat(charCount) * 0.55
        // Radius from arc-length formula: textWidth = radius * totalAngle
        let rawRadius: CGFloat = textWidth / CGFloat(max(abs(totalAngle), 0.01))
        // Cap radius so the view never blows up at small angles
        let maxRadius: CGFloat = 300
        let radius: CGFloat = min(rawRadius, maxRadius)
        let anglePerChar = charCount > 1 ? totalAngle / Double(charCount - 1) : 0
        let startAngle = -totalAngle / 2

        // Compute actual bounding box from character positions
        var minX: CGFloat = 0, maxX: CGFloat = 0, minY: CGFloat = 0, maxY: CGFloat = 0
        for i in 0..<charCount {
            let angle = startAngle + anglePerChar * Double(i)
            let x = CGFloat(sin(angle)) * radius
            let y = -CGFloat(cos(angle)) * radius
            minX = min(minX, x); maxX = max(maxX, x)
            minY = min(minY, y); maxY = max(maxY, y)
        }
        let padding: CGFloat = config.fontSize
        let boundsWidth = (maxX - minX) + padding * 2
        let boundsHeight = (maxY - minY) + padding * 2
        let centerX = (minX + maxX) / 2
        let centerY = (minY + maxY) / 2

        return AnyView(
            ZStack {
                ForEach(Array(characters.enumerated()), id: \.offset) { index, char in
                    let angle = startAngle + anglePerChar * Double(index)
                    Text(char)
                        .font(config.font)
                        .foregroundColor(config.foregroundColor)
                        .italic(config.italic)
                        .bold(config.fontWeight == .bold || config.fontWeight == .heavy || config.fontWeight == .black)
                        .rotationEffect(.radians(angle))
                        .offset(
                            x: CGFloat(sin(angle)) * radius - centerX,
                            y: -CGFloat(cos(angle)) * radius - centerY
                        )
                }
            }
            .frame(width: boundsWidth, height: boundsHeight)
            .scaleEffect(config.scaleEffect)
            .rotationEffect(config.rotation)
        )
    }
}

// MARK: - Typewriter Effect (animated)

public struct TypewriterText: View {
    public let text: String
    public let config: TextStyleConfig

    @State private var displayedCount: Int = 0

    public init(text: String, config: TextStyleConfig) {
        self.text = text
        self.config = config
    }

    public var body: some View {
        Text(String(text.prefix(displayedCount)))
            .font(config.font)
            .tracking(config.letterSpacing)
            .kerning(config.kerning)
            .foregroundColor(config.foregroundColor)
            .italic(config.italic)
            .underline(config.underline, color: config.underlineColor)
            .strikethrough(config.strikethrough, color: config.strikethroughColor)
            .onAppear {
                displayedCount = 0
                startTyping()
            }
    }

    private func startTyping() {
        let totalChars = text.count
        guard totalChars > 0 else { return }
        for i in 1...totalChars {
            DispatchQueue.main.asyncAfter(deadline: .now() + Double(i) * 0.06) {
                displayedCount = i
            }
        }
    }
}

// MARK: - View Helper

extension View {
    @ViewBuilder
    func ifLet<T, Content: View>(_ value: T?, transform: (Self, T) -> Content) -> some View {
        if let value = value {
            transform(self, value)
        } else {
            self
        }
    }
}
