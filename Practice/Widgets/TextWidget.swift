import SwiftUI

struct TextWidget: View {
    
    @Binding var controller: String
    var title: String
    var icon: String
    var isSecure: Bool = false
    
    
    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: icon )
                .foregroundColor(.gray)

            if isSecure {
                SecureField(title, text: $controller)
                    .tint(.yellow)
            } else {
                TextField(title, text: $controller)
                    .textInputAutocapitalization(.never)
                    .keyboardType(.emailAddress)
                    .tint(.yellow)
            }

        }
        .padding()
        .background(.white)
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(Color.gray.opacity(0.3), lineWidth: 1)
        )
        .clipShape(RoundedRectangle(cornerRadius: 20))
    }
}
 
