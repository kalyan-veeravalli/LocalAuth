import SwiftUI
import LocalAuthentication

struct LoginView: View { 
    @State var email: String = ""
    @State var password: String = ""
    @State private var showSaveAlert = false
    
    var body: some View {
        ZStack{
            LinearGradient(
                colors: [Color.yellow.opacity(0.6),Color.white],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            VStack(spacing: 15) {
                TextWidget( controller: $email, title:"Enter Email", icon: "envelope.fill").onChange(of: email) {
                    guard email.contains("@") else { return }
                    
                    if let savedPassword = KeyChainHelper.shared.readPassword(account: email) {
                        DispatchQueue.main.async {
                            password = savedPassword
                        }
                    } else {
                        password = ""
                    }
                }

                TextWidget(controller: $password, title:"Enter Password",icon: "lock.fill",isSecure: true)
                Spacer().frame(height:1)
                Button{
                    showSaveAlert = true
                }label: {
                    Text("Login")
                        .font(.system(size: 18,weight: .bold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(.yellow)
                        .clipShape(RoundedRectangle(cornerRadius: 20.0))
                }.frame(width: .infinity)
            }.padding()
            .background(.white)
            .cornerRadius(20.0)
            .shadow(radius: 10.0)
            .padding()
        }.alert("Save Password?", isPresented: $showSaveAlert) {
            
            Button("Save") {
                KeyChainHelper.shared.save(password: password, account: email)
                print("✅ Password saved")
            }
            
            Button("Not Now", role: .cancel) {
                print("❌ User chose not to save")
            }
            
        } message: {
            Text("Do you want to save your password securely?")
        }
    }
}
