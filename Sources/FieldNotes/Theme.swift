import SwiftUI

// Design tokens — editorial lab notebook.
// Canvas: warm paper, never pure white. Ink: near-black warm. Accent: single amber.
// Depth comes from color blocks + hairlines, not shadows. No AI-purple gradients.

enum Ink {
    // Warm paper family
    static let paper = Color(uiColor: UIColor { traits in
        traits.userInterfaceStyle == .dark
            ? UIColor(red: 0.11, green: 0.11, blue: 0.10, alpha: 1)
            : UIColor(red: 0.969, green: 0.961, blue: 0.937, alpha: 1) // #F7F5EF
    })
    static let paperSoft = Color(uiColor: UIColor { traits in
        traits.userInterfaceStyle == .dark
            ? UIColor(red: 0.15, green: 0.15, blue: 0.14, alpha: 1)
            : UIColor(red: 0.941, green: 0.929, blue: 0.902, alpha: 1)
    })
    static let card = Color(uiColor: UIColor { traits in
        traits.userInterfaceStyle == .dark
            ? UIColor(red: 0.18, green: 0.18, blue: 0.17, alpha: 1)
            : UIColor(red: 0.910, green: 0.894, blue: 0.859, alpha: 1)
    })
    static let text = Color(uiColor: UIColor { traits in
        traits.userInterfaceStyle == .dark
            ? UIColor(red: 0.93, green: 0.92, blue: 0.89, alpha: 1)
            : UIColor(red: 0.106, green: 0.098, blue: 0.086, alpha: 1) // #1C1B19
    })
    static let textMuted = Color(uiColor: UIColor { traits in
        traits.userInterfaceStyle == .dark
            ? UIColor(red: 0.66, green: 0.65, blue: 0.62, alpha: 1)
            : UIColor(red: 0.42, green: 0.40, blue: 0.36, alpha: 1)
    })
    static let hairline = Color(uiColor: UIColor { traits in
        traits.userInterfaceStyle == .dark
            ? UIColor(red: 0.30, green: 0.29, blue: 0.27, alpha: 1)
            : UIColor(red: 0.82, green: 0.80, blue: 0.75, alpha: 1)
    })
    // Single accent — amber, used sparingly
    static let accent = Color(uiColor: UIColor { traits in
        traits.userInterfaceStyle == .dark
            ? UIColor(red: 0.85, green: 0.62, blue: 0.30, alpha: 1)
            : UIColor(red: 0.62, green: 0.36, blue: 0.12, alpha: 1) // deep amber, readable on paper
    })
    static let accentSoft = Color(uiColor: UIColor { traits in
        traits.userInterfaceStyle == .dark
            ? UIColor(red: 0.30, green: 0.22, blue: 0.12, alpha: 1)
            : UIColor(red: 0.94, green: 0.87, blue: 0.74, alpha: 1)
    })
    // Status tones for HARD / HYP / BLOCKER
    static let hard = Color(uiColor: UIColor { traits in
        traits.userInterfaceStyle == .dark
            ? UIColor(red: 0.42, green: 0.72, blue: 0.56, alpha: 1)
            : UIColor(red: 0.16, green: 0.42, blue: 0.27, alpha: 1)
    })
    static let hypothesis = Color(uiColor: UIColor { traits in
        traits.userInterfaceStyle == .dark
            ? UIColor(red: 0.88, green: 0.72, blue: 0.38, alpha: 1)
            : UIColor(red: 0.55, green: 0.36, blue: 0.08, alpha: 1)
    })
    static let blocker = Color(uiColor: UIColor { traits in
        traits.userInterfaceStyle == .dark
            ? UIColor(red: 0.86, green: 0.50, blue: 0.46, alpha: 1)
            : UIColor(red: 0.58, green: 0.22, blue: 0.18, alpha: 1)
    })
}

// Spacing scale: 4 / 8 / 12 / 16 / 24 / 32 / 48
enum Space {
    static let xs: CGFloat = 4
    static let sm: CGFloat = 8
    static let md: CGFloat = 12
    static let lg: CGFloat = 16
    static let xl: CGFloat = 24
    static let xxl: CGFloat = 32
    static let section: CGFloat = 48
}

enum Radius {
    static let sm: CGFloat = 6
    static let md: CGFloat = 8
    static let lg: CGFloat = 12
}
