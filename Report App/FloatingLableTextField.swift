//
//  FloatingLableTextField.swift
//  Report App
//
//  Created by Rishi Bagda on 30/01/26.
//

import SwiftUI

struct FloatingLableTextField: View {
    let title: String
    @Binding var text: String
    
    @Environment(\.colorScheme) private var scheme
    
    @FocusState private var isFocused: Bool
    
    var shouldFloat: Bool {
        isFocused || !text.isEmpty
    }
    var borderColor: Color {
        isFocused ? Color.accentColor : Color(UIColor.separator)
    }
    
    var lableColor: Color {
        isFocused ? Color.accentColor : Color(UIColor.secondaryLabel)
    }
    
    
    var body: some View {
        ZStack(alignment: .leading) {
            
            // Broder
            RoundedRectangle(cornerRadius: 12)
                .stroke(borderColor, lineWidth: 1)
                .frame(height: 56)
                
            
           // Floting Lable
            Text(title)
                .foregroundColor(shouldFloat ? .blue : .gray)
                .font(.system(size: shouldFloat ? 12 : 16))
                .padding(.horizontal, 12)
                .background(Color(.systemBackground))
                .offset(x: 8, y: shouldFloat ? -26 :0)
                .animation(.easeOut(duration: 0.2),value: shouldFloat)
            
            // TextField
            TextField("", text: $text)
                .padding(.horizontal, 14)
                .padding(.top, 7)
                .frame(height: 56)
        }
        
    }
}

#Preview {
    FloatingLableTextField(title: "Rishi Bagda", text: .constant("title"))
}
