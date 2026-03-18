import SwiftUI

// Componente de Botón
struct LearningOptionButton: View {
    let title: String
    let iconSystemName: String
    let color: Color
    
    var body: some View {
        VStack {
            Image(systemName: iconSystemName)
                .resizable()
                .scaledToFit()
                .frame(width: 160, height: 160)
                .foregroundColor(.white)
                .padding(.bottom, 15)
            
            Text(title)
                .font(.system(size: 40, weight: .bold, design: .rounded))
                .foregroundColor(.white)
        }
        .frame(width: 320, height: 320)
        .background(color)
        .cornerRadius(25)
        .shadow(color: color.opacity(0.6), radius: 8, x: 0, y: 5)
    }
}

struct LearnOptionsView: View {
    
    let abecedarioColor = Color(red: 0.25, green: 0.77, blue: 0.72)
    let numbersColor = Color(red: 0.94, green: 0.35, blue: 0.58)
    let palabrasYFrasesColor = Color(red: 0.99, green: 0.76, blue: 0.29)
    let storiesColor = Color(red: 0.9, green: 0.3, blue: 0.7)
    let titleColor = Color(red: 0.31, green: 0.35, blue: 0.53)

    let columns: [GridItem] = [
        GridItem(.adaptive(minimum: 320), spacing: 15),
        GridItem(.adaptive(minimum: 320), spacing: 15)
    ]
    
    var body: some View {
        GeometryReader { fullView in
            ZStack {
                // NUEVO FONDO
                PlayfulBackgroundView()
                
                ScrollView {
                    VStack(spacing: 40) {
                        Text("¿Qué quieres aprender?")
                            .font(.system(size: 55, weight: .bold, design: .rounded))
                            .foregroundColor(titleColor)
                            .padding(.top, 40)
                            .shadow(color: .white, radius: 2)
                        
                        LazyVGrid(columns: columns, spacing: 15) {
                            NavigationLink(destination: LearnAbecedarioView()) {
                                LearningOptionButton(title: "Abecedario", iconSystemName: "a.square.fill", color: abecedarioColor)
                            }
                            .buttonStyle(PlainButtonStyle())
                            
                            NavigationLink(destination: LearnNumerosView()) {
                                LearningOptionButton(title: "Números", iconSystemName: "square.grid.2x2.fill", color: numbersColor)
                            }
                            .buttonStyle(PlainButtonStyle())
                            
                            NavigationLink(destination: LearnPalabrasYFrasesView()) {
                                LearningOptionButton(title: "Palabras y Frases", iconSystemName: "text.bubble.fill", color: palabrasYFrasesColor)
                            }
                            .buttonStyle(PlainButtonStyle())
                            
                            NavigationLink(destination: LearnCuentosView()) {
                                LearningOptionButton(title: "Cuentos", iconSystemName: "book.closed.fill", color: storiesColor)
                            }
                            .buttonStyle(PlainButtonStyle())
                        }
                        .padding(.horizontal, 20)
                        
                        Spacer()
                    }
                }
            }
            .navigationTitle("Aprender")
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarBackButtonHidden(true)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    MimicoBackButton()
                }
            }
        }
    }
}

#Preview{
    LearnOptionsView()
}
