import SwiftUI

struct ContentView: View {
    @EnvironmentObject private var themeManager: ThemeManager
    @State private var selectedThemeType: ThemeType = .light
    
    var body: some View {
        VStack(spacing: 20) {
            Picker("Select Theme", selection: $selectedThemeType) {
                ForEach(ThemeType.allCases, id: \.self) { theme in
                    Text(theme.rawValue)
                }
            }
            .pickerStyle(.segmented)
            .padding(.horizontal, 20)
            .onChange(of: selectedThemeType) { _, newValue in
                themeManager.setTheme(newValue)
            }
            Text("Theme Demo")
                .font(themeManager.selectedTheme.largeTitleFont)
                .foregroundColor(themeManager.selectedTheme.primaryThemeColor)
            
            HStack(spacing: 20) {
                Button(action: {
                    // Confirm action
                }) {
                    Text("Confirm")
                        .font(themeManager.selectedTheme.normalBtnTitleFont)
                        .foregroundColor(themeManager.selectedTheme.affirmBtnTitleColor)
                        .padding()
                        .background(themeManager.selectedTheme.primaryThemeColor)
                        .cornerRadius(8)
                }
                
                Button(action: {
                    // Cancel action
                }) {
                    Text("Cancel")
                        .font(themeManager.selectedTheme.boldBtnTitleFont)
                        .foregroundColor(themeManager.selectedTheme.negativeBtnTitleColor)
                        .padding()
                        .background(themeManager.selectedTheme.secondoryThemeColor)
                        .cornerRadius(8)
                }
            }
            VStack(spacing: 10) {
                Text("Text with different styles:")
                    .font(themeManager.selectedTheme.bodyTextFont)
                    .foregroundColor(themeManager.selectedTheme.bodyTextColor)
                
                Text("Title")
                    .font(themeManager.selectedTheme.textTitleFont)
                    .foregroundColor(themeManager.selectedTheme.bodyTextColor)
                
                Text("Body")
                    .font(themeManager.selectedTheme.bodyTextFont)
                    .foregroundColor(themeManager.selectedTheme.bodyTextColor)
                
                Text("Caption")
                    .font(themeManager.selectedTheme.captionTxtFont)
                    .foregroundColor(themeManager.selectedTheme.bodyTextColor)
            }
            .padding()
            .background(themeManager.selectedTheme.textBoxColor)
            .cornerRadius(8)
            
            Spacer()
        }
        .padding(.top, 150.0)
        .edgesIgnoringSafeArea(.all)
    }
}

