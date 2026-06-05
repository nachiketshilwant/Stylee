//
//  ContentView.swift
//  stylee
//
//  Created by Nachiket Shilwant on 29/03/26.
//

import SwiftUI
import TextStyleKit

struct ContentView: View {
    @State private var selectedTab: Tab = .presets

    enum Tab: String, CaseIterable {
        case presets = "Presets"
        case effects = "Effects"
        case custom = "Custom"
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                Picker("Section", selection: $selectedTab) {
                    ForEach(Tab.allCases, id: \.self) { tab in
                        Text(tab.rawValue).tag(tab)
                    }
                }
                .pickerStyle(.segmented)
                .padding()

                switch selectedTab {
                case .presets:
                    PresetsGalleryView()
                case .effects:
                    EffectsGalleryView()
                case .custom:
                    CustomStyleView()
                }
            }
            .navigationTitle("Stylee")
        }
    }
}

// MARK: - Presets Gallery

struct PresetsGalleryView: View {
    var body: some View {
        ScrollView {
            LazyVStack(spacing: 20) {
                ForEach(TextStylePreset.allCases) { preset in
                    VStack(alignment: .leading, spacing: 8) {
                        Text(preset.displayName)
                            .font(.caption)
                            .foregroundColor(.secondary)
                            .padding(.horizontal)
                        StyledText("The quick brown fox", preset: preset)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 8)
                            .background(Color.white.opacity(0.001))
                            .cornerRadius(12)
                            .shadow(color: .black.opacity(0.05), radius: 4, x: 0, y: 2)
                            .padding(.horizontal)
                    }
                }
            }
            .padding(.vertical)
        }
        .background(Color(.sRGB, white: 0.95, opacity: 1))
    }
}

// MARK: - Effects Gallery

struct EffectsGalleryView: View {
    private let demoConfig = TextStyleBuilder()
        .fontSize(28)
        .fontWeight(.bold)
        .fontDesign(.rounded)
        .foregroundColor(.indigo)
        .build()

    private var darkEffects: Set<TextEffect> {
        [.neon, .vaporwave, .fire]
    }

    private func configForEffect(_ effect: TextEffect) -> TextStyleConfig {
        switch effect {
        case .gradientText:
            return TextStyleBuilder()
                .fontSize(32)
                .fontWeight(.heavy)
                .fontDesign(.rounded)
                .gradientTextColors([.red, .orange, .yellow, .green, .blue, .purple], startPoint: .leading, endPoint: .trailing)
                .build()
        case .imageText:
            return TextStyleBuilder()
                .fontSize(40)
                .fontWeight(.black)
                .fontDesign(.rounded)
                .textImageName("SampleTexture")
                .build()
        default:
            return demoConfig
        }
    }

    var body: some View {
        ScrollView {
            LazyVStack(spacing: 20) {
                ForEach(TextEffect.allCases) { effect in
                    VStack(alignment: .leading, spacing: 8) {
                        Text(effect.displayName)
                            .font(.caption)
                            .foregroundColor(.secondary)
                            .padding(.horizontal)
                        StyledText("Stylee", config: configForEffect(effect), effect: effect)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                            .background(darkEffects.contains(effect) ? Color.black : Color.white)
                            .cornerRadius(12)
                            .shadow(color: .black.opacity(0.05), radius: 4, x: 0, y: 2)
                            .padding(.horizontal)
                    }
                }
            }
            .padding(.vertical)
        }
        .background(Color(.sRGB, white: 0.95, opacity: 1))
    }
}

// MARK: - Custom Style Builder View

struct CustomStyleView: View {
    @State private var sampleText: String = "Hello Stylee!"
    @State private var fontSize: CGFloat = 24
    @State private var selectedWeight: Int = 4
    @State private var selectedDesign: Int = 0
    @State private var selectedEffects: Set<TextEffect> = []
    @State private var textColorHue: Double = 0.6
    @State private var isItalic: Bool = false
    @State private var isUnderline: Bool = false
    @State private var letterSpacing: CGFloat = 0
    @State private var hasShadow: Bool = false
    @State private var showCopied: Bool = false
    @State private var selectedPreset: TextStylePreset? = nil
    @State private var curveDegrees: Double = 180
    @State private var gradientColorPreset: Int = 0
    @State private var textImageName: String = "SampleTexture"

    private let gradientPresets: [(String, [Color], UnitPoint, UnitPoint)] = [
        ("Rainbow", [.red, .orange, .yellow, .green, .blue, .purple], .leading, .trailing),
        ("Sunset", [.red, .orange, .yellow], .topLeading, .bottomTrailing),
        ("Ocean", [.cyan, .blue, .purple], .top, .bottom),
        ("Fire", [.yellow, .orange, .red], .bottom, .top),
        ("Neon", [.green, .cyan, .blue], .leading, .trailing),
        ("Rose", [.pink, .red, .purple], .topLeading, .bottomTrailing),
    ]

    private let weights: [(String, Font.Weight)] = [
        ("Ultralight", .ultraLight), ("Thin", .thin), ("Light", .light),
        ("Regular", .regular), ("Medium", .medium), ("Semibold", .semibold),
        ("Bold", .bold), ("Heavy", .heavy), ("Black", .black)
    ]

    private struct FontOption: Identifiable, Hashable {
        let id: Int
        let name: String
        let design: Font.Design?
        let customFont: String?
    }

    private let fontOptions: [FontOption] = [
        FontOption(id: 0, name: "Default", design: .default, customFont: nil),
        FontOption(id: 1, name: "Rounded", design: .rounded, customFont: nil),
        FontOption(id: 2, name: "Serif", design: .serif, customFont: nil),
        FontOption(id: 3, name: "Mono", design: .monospaced, customFont: nil),
        FontOption(id: 4, name: "Helvetica", design: nil, customFont: "Helvetica Neue"),
        FontOption(id: 5, name: "Georgia", design: nil, customFont: "Georgia"),
        FontOption(id: 6, name: "Avenir", design: nil, customFont: "Avenir"),
        FontOption(id: 7, name: "Futura", design: nil, customFont: "Futura"),
        FontOption(id: 8, name: "Didot", design: nil, customFont: "Didot"),
        FontOption(id: 9, name: "Palatino", design: nil, customFont: "Palatino"),
        FontOption(id: 10, name: "Copperplate", design: nil, customFont: "Copperplate"),
        FontOption(id: 11, name: "Baskerville", design: nil, customFont: "Baskerville"),
    ]

    private var darkEffects: Set<TextEffect> {
        [.neon, .vaporwave, .fire]
    }

    private var currentConfig: TextStyleConfig {
        let option = fontOptions[selectedDesign]
        var builder = TextStyleBuilder()
            .fontSize(fontSize)
            .fontWeight(weights[selectedWeight].1)
            .foregroundColor(Color(hue: textColorHue, saturation: 0.8, brightness: 0.8))
            .letterSpacing(letterSpacing)
            .italic(isItalic)
            .underline(isUnderline)
            .shadow(
                color: hasShadow ? .black.opacity(0.3) : .clear,
                radius: hasShadow ? 4 : 0,
                x: 0,
                y: hasShadow ? 3 : 0
            )
            .curveDegrees(Angle(degrees: curveDegrees))
        if selectedEffects.contains(.gradientText) {
            let preset = gradientPresets[gradientColorPreset]
            builder = builder.gradientTextColors(preset.1, startPoint: preset.2, endPoint: preset.3)
        }
        if selectedEffects.contains(.imageText) {
            builder = builder.textImageName(textImageName)
        }
        if let customFont = option.customFont {
            builder = builder.font(.custom(customFont, size: fontSize))
        } else if let design = option.design {
            builder = builder.fontDesign(design)
        }
        return builder.build()
    }

    private var customDisplayName: String {
        var parts: [String] = []
        if let preset = selectedPreset {
            parts.append(preset.displayName)
        }
        parts.append("\(Int(fontSize))pt")
        parts.append(weights[selectedWeight].0)
        parts.append(fontOptions[selectedDesign].name)
        if isItalic { parts.append("Italic") }
        if isUnderline { parts.append("Underline") }
        if hasShadow { parts.append("Shadow") }
        for effect in selectedEffects.sorted(by: { $0.rawValue < $1.rawValue }) { parts.append(effect.displayName) }
        return parts.joined(separator: " · ")
    }

    private var swiftUICode: String {
        let option = fontOptions[selectedDesign]
        var lines: [String] = []
        lines.append("// SwiftUI — TextStyleKit")
        lines.append("let config = TextStyleBuilder()")

        if let customFont = option.customFont {
            lines.append("    .font(.custom(\"\(customFont)\", size: \(Int(fontSize))))")
        } else {
            lines.append("    .fontSize(\(Int(fontSize)))")
            if let design = option.design, design != .default {
                let designName: String
                switch design {
                case .rounded: designName = ".rounded"
                case .serif: designName = ".serif"
                case .monospaced: designName = ".monospaced"
                default: designName = ".default"
                }
                lines.append("    .fontDesign(\(designName))")
            }
        }

        let weightName = weightCodeName(weights[selectedWeight].1)
        if weightName != ".regular" {
            lines.append("    .fontWeight(\(weightName))")
        }

        lines.append("    .foregroundColor(Color(hue: \(String(format: "%.2f", textColorHue)), saturation: 0.8, brightness: 0.8))")

        if letterSpacing > 0 {
            lines.append("    .letterSpacing(\(String(format: "%.1f", letterSpacing)))")
        }
        if isItalic { lines.append("    .italic()") }
        if isUnderline { lines.append("    .underline()") }
        if hasShadow {
            lines.append("    .shadow(color: .black.opacity(0.3), radius: 4, x: 0, y: 3)")
        }
        if selectedEffects.contains(.gradientText) {
            let preset = gradientPresets[gradientColorPreset]
            let colorNames = preset.1.map { colorCodeName($0) }
            lines.append("    .gradientTextColors([\(colorNames.joined(separator: ", "))], startPoint: \(unitPointCodeName(preset.2)), endPoint: \(unitPointCodeName(preset.3)))")
        }
        if selectedEffects.contains(.imageText) {
            lines.append("    .textImageName(\"\(textImageName)\")")
        }
        if selectedEffects.contains(.curve) {
            lines.append("    .curveDegrees(Angle(degrees: \(Int(curveDegrees))))")
        }
        lines.append("    .build()")
        lines.append("")

        if !selectedEffects.isEmpty {
            let effectsList = selectedEffects.sorted(by: { $0.rawValue < $1.rawValue }).map { ".\($0.rawValue)" }.joined(separator: ", ")
            lines.append("StyledText(\"\(sampleText)\", config: config, effects: [\(effectsList)])")
        } else {
            lines.append("StyledText(\"\(sampleText)\", config: config)")
        }

        return lines.joined(separator: "\n")
    }

    private var uiKitCode: String {
        let option = fontOptions[selectedDesign]
        var lines: [String] = []
        lines.append("// UIKit equivalent (no TextStyleKit dependency)")
        lines.append("let label = UILabel()")
        lines.append("label.text = \"\(sampleText)\"")

        if let customFont = option.customFont {
            lines.append("label.font = UIFont(name: \"\(customFont)\", size: \(Int(fontSize)))")
        } else if let design = option.design {
            let weightName = uiKitWeightName(weights[selectedWeight].1)
            switch design {
            case .rounded:
                lines.append("if let descriptor = UIFont.systemFont(ofSize: \(Int(fontSize)), weight: \(weightName)).fontDescriptor.withDesign(.rounded) {")
                lines.append("    label.font = UIFont(descriptor: descriptor, size: \(Int(fontSize)))")
                lines.append("}")
            case .serif:
                lines.append("if let descriptor = UIFont.systemFont(ofSize: \(Int(fontSize)), weight: \(weightName)).fontDescriptor.withDesign(.serif) {")
                lines.append("    label.font = UIFont(descriptor: descriptor, size: \(Int(fontSize)))")
                lines.append("}")
            case .monospaced:
                lines.append("label.font = UIFont.monospacedSystemFont(ofSize: \(Int(fontSize)), weight: \(weightName))")
            default:
                lines.append("label.font = UIFont.systemFont(ofSize: \(Int(fontSize)), weight: \(weightName))")
            }
        }

        lines.append("label.textColor = UIColor(hue: \(String(format: "%.2f", textColorHue)), saturation: 0.8, brightness: 0.8, alpha: 1.0)")

        if letterSpacing > 0 {
            lines.append("")
            lines.append("let attributedString = NSMutableAttributedString(string: \"\(sampleText)\")")
            lines.append("attributedString.addAttribute(.kern, value: \(String(format: "%.1f", letterSpacing)), range: NSRange(location: 0, length: \"\(sampleText)\".count))")
            if isUnderline {
                lines.append("attributedString.addAttribute(.underlineStyle, value: NSUnderlineStyle.single.rawValue, range: NSRange(location: 0, length: \"\(sampleText)\".count))")
            }
            lines.append("label.attributedText = attributedString")
        } else if isUnderline {
            lines.append("")
            lines.append("let attributedString = NSMutableAttributedString(string: \"\(sampleText)\")")
            lines.append("attributedString.addAttribute(.underlineStyle, value: NSUnderlineStyle.single.rawValue, range: NSRange(location: 0, length: \"\(sampleText)\".count))")
            lines.append("label.attributedText = attributedString")
        }

        if hasShadow {
            lines.append("")
            lines.append("label.layer.shadowColor = UIColor.black.withAlphaComponent(0.3).cgColor")
            lines.append("label.layer.shadowOffset = CGSize(width: 0, height: 3)")
            lines.append("label.layer.shadowRadius = 4")
            lines.append("label.layer.shadowOpacity = 1")
        }

        if selectedEffects.contains(.gradientText) {
            let preset = gradientPresets[gradientColorPreset]
            let uiColors = preset.1.map { "\(colorUIKitName($0)).cgColor" }
            lines.append("")
            lines.append("// Gradient text effect")
            lines.append("let gradientLayer = CAGradientLayer()")
            lines.append("gradientLayer.colors = [\(uiColors.joined(separator: ", "))]")
            lines.append("gradientLayer.startPoint = CGPoint(x: \(unitPointCGX(preset.2)), y: \(unitPointCGY(preset.2)))")
            lines.append("gradientLayer.endPoint = CGPoint(x: \(unitPointCGX(preset.3)), y: \(unitPointCGY(preset.3)))")
            lines.append("gradientLayer.frame = label.bounds")
            lines.append("")
            lines.append("let textRenderer = UIGraphicsImageRenderer(bounds: label.bounds)")
            lines.append("let gradientImage = textRenderer.image { ctx in")
            lines.append("    gradientLayer.render(in: ctx.cgContext)")
            lines.append("}")
            lines.append("label.textColor = UIColor(patternImage: gradientImage)")
        }

        if selectedEffects.contains(.imageText) {
            lines.append("")
            lines.append("// Image-filled text effect")
            lines.append("if let image = UIImage(named: \"\(textImageName)\") {")
            lines.append("    label.textColor = UIColor(patternImage: image)")
            lines.append("}")
        }

        return lines.joined(separator: "\n")
    }

    private func weightCodeName(_ weight: Font.Weight) -> String {
        switch weight {
        case .ultraLight: return ".ultraLight"
        case .thin: return ".thin"
        case .light: return ".light"
        case .regular: return ".regular"
        case .medium: return ".medium"
        case .semibold: return ".semibold"
        case .bold: return ".bold"
        case .heavy: return ".heavy"
        case .black: return ".black"
        default: return ".regular"
        }
    }

    private func uiKitWeightName(_ weight: Font.Weight) -> String {
        switch weight {
        case .ultraLight: return ".ultraLight"
        case .thin: return ".thin"
        case .light: return ".light"
        case .regular: return ".regular"
        case .medium: return ".medium"
        case .semibold: return ".semibold"
        case .bold: return ".bold"
        case .heavy: return ".heavy"
        case .black: return ".black"
        default: return ".regular"
        }
    }

    private func colorCodeName(_ color: Color) -> String {
        switch color {
        case .red: return ".red"
        case .orange: return ".orange"
        case .yellow: return ".yellow"
        case .green: return ".green"
        case .blue: return ".blue"
        case .purple: return ".purple"
        case .cyan: return ".cyan"
        case .pink: return ".pink"
        default: return ".red"
        }
    }

    private func colorUIKitName(_ color: Color) -> String {
        switch color {
        case .red: return "UIColor.red"
        case .orange: return "UIColor.orange"
        case .yellow: return "UIColor.yellow"
        case .green: return "UIColor.green"
        case .blue: return "UIColor.blue"
        case .purple: return "UIColor.purple"
        case .cyan: return "UIColor.cyan"
        case .pink: return "UIColor.systemPink"
        default: return "UIColor.red"
        }
    }

    private func unitPointCodeName(_ point: UnitPoint) -> String {
        switch point {
        case .leading: return ".leading"
        case .trailing: return ".trailing"
        case .top: return ".top"
        case .bottom: return ".bottom"
        case .topLeading: return ".topLeading"
        case .topTrailing: return ".topTrailing"
        case .bottomLeading: return ".bottomLeading"
        case .bottomTrailing: return ".bottomTrailing"
        case .center: return ".center"
        default: return ".leading"
        }
    }

    private func unitPointCGX(_ point: UnitPoint) -> String {
        switch point {
        case .leading, .bottomLeading, .topLeading: return "0"
        case .trailing, .bottomTrailing, .topTrailing: return "1"
        case .top, .bottom, .center: return "0.5"
        default: return "0"
        }
    }

    private func unitPointCGY(_ point: UnitPoint) -> String {
        switch point {
        case .top, .topLeading, .topTrailing: return "0"
        case .bottom, .bottomLeading, .bottomTrailing: return "1"
        case .leading, .trailing, .center: return "0.5"
        default: return "0"
        }
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                // Preview
                StyledText(sampleText, config: currentConfig, effects: selectedEffects)
                    .frame(maxWidth: .infinity)
                    .frame(minHeight: 80)
                    .padding()
                    .background(!selectedEffects.isDisjoint(with: darkEffects) ? Color.black : Color.white)
                    .cornerRadius(16)
                    .shadow(color: .black.opacity(0.1), radius: 8, x: 0, y: 4)
                    .padding(.horizontal)

                // Display name with copy code button
                HStack {
                    Text(customDisplayName)
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Spacer()
                    Button {
                        let code = swiftUICode + "\n\n" + uiKitCode
                        UIPasteboard.general.string = code
                        showCopied = true
                        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                            showCopied = false
                        }
                    } label: {
                        HStack(spacing: 4) {
                            Image(systemName: showCopied ? "checkmark" : "doc.on.doc")
                            Text(showCopied ? "Copied!" : "Copy Code")
                        }
                        .font(.caption)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 5)
                        .background(showCopied ? Color.green.opacity(0.2) : Color.accentColor.opacity(0.1))
                        .foregroundColor(showCopied ? .green : .accentColor)
                        .cornerRadius(6)
                    }
                }
                .padding(.horizontal)

                TextField("Enter text...", text: $sampleText)
                    .textFieldStyle(.roundedBorder)
                    .padding(.horizontal)

                // Preset selector
                VStack(alignment: .leading, spacing: 4) {
                    Text("Start from Preset")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 8) {
                            Button {
                                selectedPreset = nil
                            } label: {
                                Text("None")
                                    .font(.caption)
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 6)
                                    .background(
                                        selectedPreset == nil
                                            ? Color.orange
                                            : Color.gray.opacity(0.2)
                                    )
                                    .foregroundColor(
                                        selectedPreset == nil ? .white : .primary
                                    )
                                    .cornerRadius(8)
                            }
                            ForEach(TextStylePreset.allCases) { preset in
                                Button {
                                    selectedPreset = preset
                                    applyPreset(preset)
                                } label: {
                                    Text(preset.displayName)
                                        .font(.caption)
                                        .padding(.horizontal, 12)
                                        .padding(.vertical, 6)
                                        .background(
                                            selectedPreset == preset
                                                ? Color.orange
                                                : Color.gray.opacity(0.2)
                                        )
                                        .foregroundColor(
                                            selectedPreset == preset ? .white : .primary
                                        )
                                        .cornerRadius(8)
                                }
                            }
                        }
                    }
                }
                .padding(.horizontal)

                VStack(spacing: 16) {
                    controlRow("Size", value: "\(Int(fontSize))pt") {
                        Slider(value: $fontSize, in: 10...60, step: 1)
                    }

                    controlRow("Weight", value: weights[selectedWeight].0) {
                        Slider(value: Binding(
                            get: { Double(selectedWeight) },
                            set: { selectedWeight = Int($0) }
                        ), in: 0...8, step: 1)
                    }

                    controlRow("Spacing", value: String(format: "%.1f", letterSpacing)) {
                        Slider(value: $letterSpacing, in: 0...10, step: 0.5)
                    }

                    controlRow("Color", value: "") {
                        Slider(value: $textColorHue, in: 0...1)
                            .tint(Color(hue: textColorHue, saturation: 0.8, brightness: 0.8))
                    }

                    VStack(alignment: .leading, spacing: 4) {
                        Text("Font Design")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 8) {
                                ForEach(fontOptions) { option in
                                    Button {
                                        selectedDesign = option.id
                                    } label: {
                                        Text(option.name)
                                            .font(.caption)
                                            .padding(.horizontal, 12)
                                            .padding(.vertical, 6)
                                            .background(
                                                selectedDesign == option.id
                                                    ? Color.accentColor
                                                    : Color.gray.opacity(0.2)
                                            )
                                            .foregroundColor(
                                                selectedDesign == option.id ? .white : .primary
                                            )
                                            .cornerRadius(8)
                                    }
                                }
                            }
                        }
                    }
                    .padding(.horizontal)

                    VStack(alignment: .leading, spacing: 4) {
                        Text("Effects")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 8) {
                                ForEach(TextEffect.allCases) { effect in
                                    Button {
                                        if effect == .none {
                                            selectedEffects = []
                                        } else if selectedEffects.contains(effect) {
                                            selectedEffects.remove(effect)
                                        } else {
                                            selectedEffects.insert(effect)
                                        }
                                    } label: {
                                        Text(effect.displayName)
                                            .font(.caption)
                                            .padding(.horizontal, 12)
                                            .padding(.vertical, 6)
                                            .background(
                                                (effect == .none && selectedEffects.isEmpty) || selectedEffects.contains(effect)
                                                    ? Color.accentColor
                                                    : Color.gray.opacity(0.2)
                                            )
                                            .foregroundColor(
                                                (effect == .none && selectedEffects.isEmpty) || selectedEffects.contains(effect) ? .white : .primary
                                            )
                                            .cornerRadius(8)
                                    }
                                }
                            }
                        }
                    }
                    .padding(.horizontal)

                    HStack(spacing: 16) {
                        Toggle("Italic", isOn: $isItalic)
                        Toggle("Underline", isOn: $isUnderline)
                        Toggle("Shadow", isOn: $hasShadow)
                    }
                    .font(.caption)
                    .toggleStyle(.button)
                    .padding(.horizontal)

                    if selectedEffects.contains(.curve) {
                        controlRow("Curve Degrees", value: "\(Int(curveDegrees))°") {
                            Slider(value: $curveDegrees, in: 30...360, step: 5)
                        }
                    }

                    if selectedEffects.contains(.gradientText) {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Gradient Preset")
                                .font(.caption)
                                .foregroundColor(.secondary)
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 8) {
                                    ForEach(0..<gradientPresets.count, id: \.self) { idx in
                                        Button {
                                            gradientColorPreset = idx
                                        } label: {
                                            HStack(spacing: 4) {
                                                // Mini gradient preview
                                                RoundedRectangle(cornerRadius: 3)
                                                    .fill(LinearGradient(
                                                        colors: gradientPresets[idx].1,
                                                        startPoint: .leading,
                                                        endPoint: .trailing
                                                    ))
                                                    .frame(width: 20, height: 12)
                                                Text(gradientPresets[idx].0)
                                            }
                                            .font(.caption)
                                            .padding(.horizontal, 10)
                                            .padding(.vertical, 6)
                                            .background(
                                                gradientColorPreset == idx
                                                    ? Color.accentColor
                                                    : Color.gray.opacity(0.2)
                                            )
                                            .foregroundColor(
                                                gradientColorPreset == idx ? .white : .primary
                                            )
                                            .cornerRadius(8)
                                        }
                                    }
                                }
                            }
                        }
                        .padding(.horizontal)
                    }

                    if selectedEffects.contains(.imageText) {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Image Name (from Assets)")
                                .font(.caption)
                                .foregroundColor(.secondary)
                            TextField("Image asset name", text: $textImageName)
                                .textFieldStyle(.roundedBorder)
                                .font(.caption)
                        }
                        .padding(.horizontal)
                    }
                }
            }
            .padding(.vertical)
        }
        .background(Color(.sRGB, white: 0.95, opacity: 1))
    }

    private func applyPreset(_ preset: TextStylePreset) {
        let config = preset.config
        fontSize = config.fontSize
        // Find matching weight
        if let idx = weights.firstIndex(where: { $0.1 == config.fontWeight }) {
            selectedWeight = idx
        }
        // Find matching font design
        if let idx = fontOptions.firstIndex(where: { $0.design == config.fontDesign && $0.customFont == nil }) {
            selectedDesign = idx
        }
        isItalic = config.italic
        isUnderline = config.underline
        letterSpacing = config.letterSpacing
        hasShadow = config.shadow != nil
        selectedEffects = []
    }

    private func controlRow<Content: View>(_ label: String, value: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack {
                Text(label)
                    .font(.caption)
                    .foregroundColor(.secondary)
                Spacer()
                Text(value)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            content()
        }
        .padding(.horizontal)
    }
}

#Preview {
    ContentView()
}
