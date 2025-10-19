import SwiftUI

@MainActor
final class ThemeManager: ObservableObject {
    @Published var selectedTheme: Theme
    
    init(selectedTheme: Theme = LightTheme()) {
        self.selectedTheme = selectedTheme
    }
    
    func setTheme(_ theme: ThemeType) {
        switch theme {
        case .light:
            selectedTheme = LightTheme()
        case .dark:
            selectedTheme = DarkTheme()
        case .custom:
            selectedTheme = CustomTheme()
        case .system:
            selectedTheme = Main()
        }
    }
}

protocol Theme {
    var largeTitleFont: Font { get }
    var textTitleFont: Font { get }
    var normalBtnTitleFont: Font { get }
    var boldBtnTitleFont: Font { get }
    var bodyTextFont: Font { get }
    var captionTxtFont: Font { get }
    
    var primaryThemeColor: Color { get }
    var secondoryThemeColor: Color { get }
    var affirmBtnTitleColor: Color { get }
    var negativeBtnTitleColor: Color { get }
    var bodyTextColor: Color { get }
    var textBoxColor: Color { get }
}

// MARK: - Common Font Configuration
extension Theme {
    func oswaldFont(_ size: CGFloat) -> Font {
        .custom("Oswald-BoldItalic", size: size)
    }
    
    var largeTitleFont: Font { oswaldFont(30) }
    var textTitleFont: Font { oswaldFont(24) }
    var normalBtnTitleFont: Font { oswaldFont(20) }
    var boldBtnTitleFont: Font { oswaldFont(20) }
    var bodyTextFont: Font { oswaldFont(18) }
    var captionTxtFont: Font { oswaldFont(20) }
}

//MARK: Automatic theme switching according to the device theme.
struct Main: Theme {
    var primaryThemeColor: Color { return Color("primaryThemeColor") }
    var secondoryThemeColor: Color { return Color("secondoryThemeColor") }
    var affirmBtnTitleColor: Color { return Color("affirmBtnTitleColor") }
    var negativeBtnTitleColor: Color { return Color("negativeBtnTitleColor") }
    var bodyTextColor: Color { return Color("bodyTextColor") }
    var textBoxColor: Color { return Color("textBoxColor") }
}


// MARK: - Light Theme
struct LightTheme: Theme {
    var primaryThemeColor: Color = .blue
    var secondoryThemeColor: Color = .gray.opacity(0.3)
    var affirmBtnTitleColor: Color = .white
    var negativeBtnTitleColor: Color = .white
    var bodyTextColor: Color = .black
    var textBoxColor: Color = .white
}

// MARK: - Dark Theme
struct DarkTheme: Theme {
    var primaryThemeColor: Color = .black
    var secondoryThemeColor: Color = .gray
    var affirmBtnTitleColor: Color = .white
    var negativeBtnTitleColor: Color = .white
    var bodyTextColor: Color = .white
    var textBoxColor: Color = .gray.opacity(0.3)
}

// MARK: - Custom Theme
struct CustomTheme: Theme {
    var primaryThemeColor: Color = .purple
    var secondoryThemeColor: Color = .pink.opacity(0.5)
    var affirmBtnTitleColor: Color = .white
    var negativeBtnTitleColor: Color = .white
    var bodyTextColor: Color = .white
    var textBoxColor: Color = .purple.opacity(0.2)
}

// MARK: - Enum for Theme Type
enum ThemeType: String, CaseIterable, Identifiable {
    case light, dark, custom, system
    var id: String { rawValue }
}
