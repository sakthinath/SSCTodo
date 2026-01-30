import SwiftUI

struct LoginView: View {
    
    @State var email: String = ""
    @State var password: String = ""
    var body: some View {
        VStack{
            TextField("Email", text: $email).primaryViewModifier( strokeColor: .yellow)
                
            TextField("Password", text: $password)
                .primaryViewModifier(cornerRadius: 16, foregroundColor: .black, strokeColor: .red, linewidth: 4)
                
            
    
            
        }  
    } 
}
