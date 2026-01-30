import SwiftUI

struct CustomModifiers: ViewModifier {
    var cornerRadius: CGFloat
    var foregroundColor: Color
    var strokeColor: Color 
    var lineWidth: CGFloat
    func body(content: Content) -> some View {
        content
            .padding()
            .foregroundStyle(foregroundColor)
            .overlay(content: { 
                RoundedRectangle(cornerRadius: cornerRadius)
                    .stroke(strokeColor, lineWidth: lineWidth)
            })
            .padding()
    }
}

extension View {
    func primaryViewModifier(cornerRadius: CGFloat = 16, foregroundColor:Color = .primary, strokeColor:Color = .green, linewidth: CGFloat = 2) -> some View {
        self.modifier(CustomModifiers(cornerRadius: cornerRadius, foregroundColor: foregroundColor, strokeColor: strokeColor, lineWidth: linewidth))
    }
}
