import UIKit

struct ColourNamer {
    static func name(r: CGFloat, g: CGFloat, b: CGFloat) -> String {
        var h: CGFloat = 0, s: CGFloat = 0, v: CGFloat = 0
        UIColor(red: r, green: g, blue: b, alpha: 1).getHue(&h, saturation: &s, brightness: &v, alpha: nil)

        let hDeg = h * 360

        // Black - only very dark
        if v < 0.08 { return "Black" }

        // White - bright AND unsaturated
        if v > 0.75 && s < 0.12 { return "White" }

        // Grey - unsaturated but not bright enough for white
        if s < 0.12 { return "Grey" }

        // Dark versions of colours
        let prefix = v < 0.35 ? "Dark " : ""

        // Light/pastel versions
        let lightPrefix = (s < 0.35 && v > 0.65) ? "Light " : ""

        let baseName: String
        switch hDeg {
        case 0..<10:    baseName = "Red"
        case 10..<20:   baseName = "Red-Orange"
        case 20..<45:   baseName = "Orange"
        case 45..<65:   baseName = "Yellow"
        case 65..<80:   baseName = "Yellow-Green"
        case 80..<160:  baseName = "Green"
        case 160..<195: baseName = "Cyan"
        case 195..<255: baseName = "Blue"
        case 255..<285: baseName = "Purple"
        case 285..<320: baseName = "Pink"
        case 320..<345: baseName = "Hot Pink"
        case 345..<360: baseName = "Red"
        default:        baseName = "Unknown"
        }

        return "\(prefix)\(lightPrefix)\(baseName)"
    }
}
