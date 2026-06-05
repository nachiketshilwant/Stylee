# TextStyleKit

A SwiftUI library providing 20 unique text style presets, 21 composable visual effects (including curved text), and a fluent builder API for creating custom text styles. Effects can be combined — select multiple at once for layered results.

## Requirements

- iOS 17+ / macOS 14+
- Swift 5.9+
- Xcode 15+

## Installation

### Swift Package Manager

Add TextStyleKit as a local package dependency:

1. In Xcode, go to **File → Add Package Dependencies...**
2. Click **Add Local...** and select the `TextStyleKit` folder
3. Add `TextStyleKit` to your app target

Or add it to your `Package.swift`:

```swift
dependencies: [
    .package(path: "../TextStyleKit")
]
```

## Quick Start

```swift
import SwiftUI
import TextStyleKit

struct MyView: View {
    var body: some View {
        // Use a preset
        StyledText("Hello World", preset: .luxury)

        // Use a preset with an effect
        StyledText("Neon Glow", preset: .neonSign, effect: .neon)

        // Combine multiple effects
        StyledText("Fire Arc", config: config, effects: [.curve, .fire])

        // Use a custom config
        let config = TextStyleBuilder()
            .fontSize(28)
            .fontWeight(.bold)
            .foregroundColor(.purple)
            .build()
        StyledText("Custom", config: config, effect: .glassy)
    }
}
```

## Usage

### Presets

Apply any of the 20 built-in style presets with a single line:

```swift
StyledText("Sample Text", preset: .classic)
StyledText("Sample Text", preset: .boldImpact)
StyledText("Sample Text", preset: .luxury)
```

**Available Presets:**

| Preset | Description |
|---|---|
| `.classic` | 20pt serif, clean and traditional |
| `.modernClean` | 22pt rounded, blue, modern feel |
| `.boldImpact` | 28pt black weight, white on red background |
| `.elegantSerif` | 24pt light serif, italic, warm brown |
| `.playful` | 26pt bold rounded, orange, slight rotation |
| `.techMono` | 18pt monospaced, green on dark background |
| `.handwritten` | 22pt serif, italic with slight tilt |
| `.minimal` | 16pt thin, gray, wide spacing |
| `.luxury` | 24pt semibold serif, gold with shadow |
| `.brutalist` | 30pt black monospaced, yellow background, red underline |
| `.neonSign` | 28pt bold rounded, cyan glow on dark |
| `.newspaper` | 20pt serif, tight spacing, generous line height |
| `.typewriterStyle` | 18pt monospaced, muted brown |
| `.chalkboard` | 24pt rounded, white on dark green |
| `.sciFi` | 22pt heavy monospaced, cyan, uppercase |
| `.artDeco` | 26pt bold serif, gold, uppercase, wide spacing |
| `.graffiti` | 32pt black rounded, pink, italic, tilted |
| `.watercolor` | 26pt light serif, multicolor gradient |
| `.copperplate` | 20pt semibold serif, copper, uppercase |
| `.digital` | 20pt bold monospaced, green on black |

### Effects

Layer any of 20 visual effects on top of any style:

```swift
StyledText("3D Text", preset: .boldImpact, effect: .threeD)
StyledText("Glass", preset: .modernClean, effect: .glassy)
StyledText("Fire!", preset: .graffiti, effect: .fire)
```

**Available Effects:**

| Effect | Description |
|---|---|
| `.none` | No effect applied |
| `.threeD` | Realistic depth with layered perspective |
| `.glassy` | Multi-layer frosted glass with reflections |
| `.neon` | Triple-layer glow with bright white core |
| `.retro` | CMYK offset print look |
| `.embossed` | Raised relief with highlight and shadow |
| `.outline` | Stroke outline around text |
| `.gradient` | Angular rainbow gradient fill |
| `.typewriter` | Animated character-by-character reveal |
| `.glitch` | RGB channel split distortion |
| `.comic` | Thick black outline with drop shadow |
| `.shadow3D` | Long cast shadow with 20 depth layers |
| `.chrome` | Metallic gradient surface |
| `.fire` | Warm flame gradient with heat shimmer |
| `.ice` | Cool frost gradient with blue aura |
| `.vaporwave` | 80s aesthetic pink-purple-cyan gradient |
| `.pixelate` | Blocky retro game style |
| `.stencil` | Military cut-out look with wide tracking |
| `.letterPress` | Pressed-into-paper emboss effect |
| `.rainbow` | Full spectrum horizontal gradient |
| `.curve` | Text arranged along a circular arc (adjustable degrees) |

### Custom Styles with TextStyleBuilder

Build fully custom styles using the fluent builder API:

```swift
let config = TextStyleBuilder()
    .fontSize(24)
    .fontWeight(.bold)
    .fontDesign(.rounded)
    .foregroundColor(.indigo)
    .letterSpacing(2.0)
    .italic()
    .shadow(color: .black.opacity(0.3), radius: 4, x: 0, y: 3)
    .build()

StyledText("Custom Style", config: config)
```

#### Start from a Preset and Override

```swift
let config = TextStyleBuilder(from: .luxury)
    .fontSize(32)
    .foregroundColor(.red)
    .build()

StyledText("Modified Luxury", config: config, effect: .chrome)
```

#### Builder Methods

| Method | Parameters | Description |
|---|---|---|
| `.fontSize(_:)` | `CGFloat` | Set font size |
| `.fontWeight(_:)` | `Font.Weight` | Set font weight |
| `.fontDesign(_:)` | `Font.Design` | Set font design (`.rounded`, `.serif`, `.monospaced`) |
| `.foregroundColor(_:)` | `Color` | Set text color |
| `.backgroundColor(_:)` | `Color?` | Set background color |
| `.gradientColors(_:)` | `[Color]` | Set gradient color array |
| `.letterSpacing(_:)` | `CGFloat` | Set tracking/letter spacing |
| `.lineSpacing(_:)` | `CGFloat` | Set line spacing |
| `.kerning(_:)` | `CGFloat` | Set kerning |
| `.italic(_:)` | `Bool` | Toggle italic (default: `true`) |
| `.underline(_:color:)` | `Bool`, `Color?` | Toggle underline with optional color |
| `.strikethrough(_:color:)` | `Bool`, `Color?` | Toggle strikethrough with optional color |
| `.shadow(color:radius:x:y:)` | `Color`, `CGFloat`, `CGFloat`, `CGFloat` | Add drop shadow |
| `.innerShadow(color:radius:x:y:)` | `Color`, `CGFloat`, `CGFloat`, `CGFloat` | Add inner shadow |
| `.opacity(_:)` | `Double` | Set opacity (0.0–1.0) |
| `.blur(_:)` | `CGFloat` | Set blur radius |
| `.rotation(_:)` | `Angle` | Set rotation angle |
| `.scaleEffect(_:)` | `CGFloat` | Set scale factor |
| `.baselineOffset(_:)` | `CGFloat` | Set baseline offset |
| `.textCase(_:)` | `Text.Case?` | Set text case (`.uppercase`, `.lowercase`) |
| `.curveDegrees(_:)` | `Angle` | Set arc angle for curve effect (default: 180°) |
| `.build()` | — | Returns the final `TextStyleConfig` |

### Direct Config

You can also create a `TextStyleConfig` directly:

```swift
let config = TextStyleConfig(
    font: .system(size: 20, weight: .bold, design: .serif),
    fontSize: 20,
    fontWeight: .bold,
    fontDesign: .serif,
    foregroundColor: .blue,
    backgroundColor: .yellow,
    letterSpacing: 2.0,
    italic: true,
    shadow: TextShadowConfig(color: .black.opacity(0.3), radius: 4, x: 0, y: 3)
)

StyledText("Direct Config", config: config, effect: .embossed)
```

## Combining Presets and Effects

Every preset works with every effect. Mix and match freely:

```swift
// Dark-background effects look best with a dark container
StyledText("Neon Sign", preset: .neonSign, effect: .neon)
    .padding()
    .background(Color.black)

// Combine luxury gold with chrome metallic
StyledText("Premium", preset: .luxury, effect: .chrome)

// Sci-fi preset with glitch distortion
StyledText("SYSTEM ERROR", preset: .sciFi, effect: .glitch)
```

### Multi-Effect Combos

Select multiple effects at once using the `effects:` parameter. Layout effects (curve, typewriter) define the text structure; visual effects layer their glow, shadow, and color treatment on top.

```swift
// Combine two or more effects
StyledText("Hello", config: config, effects: [.curve, .neon])
StyledText("Blazing", config: config, effects: [.fire, .glitch])
```

#### Recommended Combos

| Combo | Effects | Best With | Description |
|---|---|---|---|
| **Neon Arc** | `.curve` + `.neon` | `.neonSign` | Glowing curved text — great for logos |
| **Fire Ring** | `.curve` + `.fire` | `.graffiti` | Burning arc — dramatic headlines |
| **Ice Crown** | `.curve` + `.ice` | `.sciFi` | Frosty curved text — cool and clean |
| **Vapor Arc** | `.curve` + `.vaporwave` | `.artDeco` | Synthwave curve — retro futurism |
| **Glitch Neon** | `.neon` + `.glitch` | `.digital` | Flickering neon — cyberpunk aesthetic |
| **Comic Fire** | `.comic` + `.fire` | `.graffiti` | Burning comic text — action/manga style |
| **Chrome Shadow** | `.chrome` + `.shadow3D` | `.luxury` | Metallic with deep shadow — premium feel |
| **Rainbow Glow** | `.rainbow` + `.neon` | `.playful` | Spectrum with glow — festive and bold |
| **Retro Emboss** | `.retro` + `.embossed` | `.artDeco` | Vintage print with relief texture |
| **Ice Glassy** | `.ice` + `.glassy` | `.modernClean` | Frosted crystal — sleek and modern |
| **Neon Fire** | `.neon` + `.fire` | `.brutalist` | Electric flame — intense and dramatic |
| **Curved Rainbow** | `.curve` + `.rainbow` | `.playful` | Rainbow arc — party/event style |

```swift
// Neon Arc
let config = TextStyleBuilder(from: .neonSign)
    .fontSize(32)
    .curveDegrees(Angle(degrees: 180))
    .build()
StyledText("OPEN", config: config, effects: [.curve, .neon])
    .padding()
    .background(Color.black)

// Chrome Shadow
StyledText("PREMIUM", preset: .luxury, effects: [.chrome, .shadow3D])

// Glitch Neon
let cyberConfig = TextStyleBuilder(from: .digital)
    .fontSize(28)
    .foregroundColor(.green)
    .build()
StyledText("HACK", config: cyberConfig, effects: [.neon, .glitch])
    .padding()
    .background(Color.black)
```

## API Reference

### Types

- **`TextStyleConfig`** — Core style configuration struct (Equatable, Sendable)
- **`TextShadowConfig`** — Shadow configuration (color, radius, x, y)
- **`TextStylePreset`** — Enum of 20 built-in style presets (CaseIterable, Identifiable)
- **`TextEffect`** — Enum of 21 visual effects (CaseIterable, Identifiable)
- **`TextStyleBuilder`** — Fluent builder for creating custom configs
- **`StyledText`** — Main SwiftUI view for rendering styled text (supports single or multiple effects)
- **`TypewriterText`** — Animated typewriter text view
- **`CurvedText`** — Text arranged along a circular arc

## License

MIT
