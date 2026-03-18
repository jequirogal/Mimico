import SwiftUI

// MARK: - ModeButton (Componente de Botón)

struct ModeButton: View {
    let title: String
    let iconSystemName: String
    let color: Color
    
    var body: some View {
        VStack {
            Image(systemName: iconSystemName)
                .resizable()
                .scaledToFit()
                .frame(maxHeight: 180)
                .foregroundColor(.white)
                .padding(.bottom, 20)
            
            Text(title)
                .font(.system(size: 52, weight: .bold, design: .rounded))
                .minimumScaleFactor(0.6)
                .lineLimit(1)
                .foregroundColor(.white)
        }
        .padding(45)
        .frame(maxWidth: 550, maxHeight: 380)
        .background(color)
        .cornerRadius(40)
        .shadow(color: color.opacity(0.7), radius: 10, x: 0, y: 5)
    }
}

// MARK: - ModeSelectionView (Pantalla Principal)

struct ModeSelectionView: View {
    
    let learnButtonColor = Color(red: 0.25, green: 0.77, blue: 0.72) // Turquesa
    let playButtonColor = Color(red: 0.94, green: 0.35, blue: 0.58)  // Rosa
    let titleColor = Color(red: 0.31, green: 0.35, blue: 0.53) // Morado Oscuro
    
    var body: some View {
        GeometryReader { fullView in
            ZStack {
                // NUEVO FONDO
                PlayfulBackgroundView()
                
                // Contenido Principal
                VStack(alignment: .center, spacing: fullView.size.height * 0.08) {
                    
                    // Título
                    HStack(spacing: fullView.size.width * 0.02) {
                        Image(systemName: "star.fill")
                            .font(.system(size: 48))
                            .foregroundColor(.yellow)
                            .shadow(radius: 2)
                        
                        Text("¡Vamos a Aprender!")
                            .font(.system(size: 80, weight: .bold, design: .rounded))
                            .foregroundColor(titleColor)
                            .minimumScaleFactor(0.7)
                            .shadow(color: .white.opacity(0.8), radius: 0, x: 2, y: 2)
                        
                        Image(systemName: "sparkles")
                            .font(.system(size: 48))
                            .foregroundColor(.yellow)
                            .shadow(radius: 2)
                    }
                    .frame(maxWidth: .infinity, alignment: .center)
                    .padding(.top, fullView.size.height * 0.1)
                    
                    // Botones
                    VStack(spacing: 40) {
                        NavigationLink(destination: LearnOptionsView()) {
                            ModeButton(title: "Aprender", iconSystemName: "books.vertical.fill", color: learnButtonColor)
                        }
                        .buttonStyle(PlainButtonStyle())
                        
                        NavigationLink(destination: GameOptionsView()) {
                            ModeButton(title: "Jugar", iconSystemName: "gamecontroller.fill", color: playButtonColor)
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                    .padding(.horizontal, fullView.size.width * 0.10)
                    .frame(maxWidth: .infinity)
                    
                    Spacer()
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
            // BOTÓN DE REGRESO
            .navigationBarBackButtonHidden(true)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    MimicoBackButton()
                }
            }
        }
    }
}
