import SwiftUI

// MARK: - GameOptionsView (Con Fondo Divertido de Lunares)

struct GameOptionsView: View {
    
    let categories: [(title: String, targetView: String)] = [
        ("Abecedario", "AbecedarioView"),
        ("Números", "NumerosView"),
        ("Palabras y Frases", "PalabrasYFrasesView"),
        ("Pintar", "PaintView"),
        ("Minijuego Flotante", "FloatingShapesGameView"),
        ("Pizarra Mágica", "DrawingView"),
        ("Simón Dice", "SimonsView"),
        ("Modo Mixto", "ContentView")
    ]
    
    let mainTitleColor = Color(red: 0.31, green: 0.35, blue: 0.53)
    
    let categoryColors: [Color] = [
        Color(red: 0.25, green: 0.77, blue: 0.72), // Turquesa
        Color(red: 0.94, green: 0.35, blue: 0.58), // Rosa
        Color(red: 0.99, green: 0.76, blue: 0.29), // Amarillo
        Color(red: 0.53, green: 0.44, blue: 0.82), // Morado
        Color(red: 0.2, green: 0.5, blue: 0.9),   // Azul
        Color(red: 0.8, green: 0.2, blue: 0.4),   // Rojo
        Color(red: 1.0, green: 0.6, blue: 0.0),   // Naranja
        Color(red: 0.3, green: 0.5, blue: 0.7)    // Azul Grisáceo
    ]
    
    let columns = [
        GridItem(.flexible(), spacing: 30),
        GridItem(.flexible(), spacing: 30)
    ]
    
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                // 1. FONDO NUEVO: Lunares y Estrellas
                PlayfulBackgroundView()
                
                // 2. Contenido
                ScrollView {
                    VStack(spacing: 25) {
                        
                        Text("¡A Jugar!")
                            .font(.system(size: 60, weight: .heavy, design: .rounded))
                            .foregroundColor(mainTitleColor)
                            .padding(.top, 40)
                            .padding(.bottom, 15)
                            // Sombra blanca suave al texto para que destaque sobre los lunares
                            .shadow(color: .white, radius: 2)
                        
                        LazyVGrid(columns: columns, spacing: 30) {
                            ForEach(categories.indices, id: \.self) { index in
                                let category = categories[index]
                                let color = categoryColors[index % categoryColors.count]
                                
                                NavigationLink(destination: destinationView(for: category.targetView)) {
                                    GridCardView(
                                        title: category.title,
                                        imageName: imageNameFor(category.title),
                                        cardColor: color
                                    )
                                }
                                .buttonStyle(PlainButtonStyle())
                            }
                        }
                        .padding(.horizontal, 40)
                        .padding(.bottom, 50)
                    }
                    .frame(maxWidth: 900)
                    .frame(width: geometry.size.width)
                }
            }
        }
        .navigationTitle("Jugar")
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                MimicoBackButton()
            }
        }
    }
    
    @ViewBuilder
    func destinationView(for name: String) -> some View {
        switch name {
        case "AbecedarioView": AbecedarioView()
        case "NumerosView": NumerosView()
        case "PalabrasYFrasesView": PalabrasYFrasesView()
        case "PaintView": PaintView()
        case "FloatingShapesGameView": FloatingShapesGameView()
        case "DrawingView": DrawingView()
        case "SimonsView": SimonsView()
        case "ContentView": ContentView()
        default: ContentView()
        }
    }
    
    func imageNameFor(_ title: String) -> String {
        switch title {
        case "Abecedario": return "textformat.abc"
        case "Números": return "number"
        case "Palabras y Frases": return "bubble.left.and.bubble.right.fill"
        case "Pintar": return "paintbrush.fill"
        case "Minijuego Flotante": return "sign_juego_flotante"
        case "Pizarra Mágica": return "pencil.and.scribble"
        case "Simón Dice": return "circle.grid.3x3.fill"
        case "Modo Mixto": return "shuffle.circle.fill"
        default: return "logo_mimico"
        }
    }
}

// MARK: - GridCardView

struct GridCardView: View {
    let title: String
    let imageName: String
    let cardColor: Color
    
    var isSystemImage: Bool {
        let systemIcons = [
            "textformat.abc",
            "number",
            "bubble.left.and.bubble.right.fill",
            "paintbrush.fill",
            "pencil.and.scribble",
            "circle.grid.3x3.fill",
            "shuffle.circle.fill"
        ]
        return systemIcons.contains(imageName)
    }
    
    var body: some View {
        VStack(spacing: 20) {
            ZStack {
                if isSystemImage {
                    Image(systemName: imageName)
                        .resizable()
                        .scaledToFit()
                        .foregroundColor(.white.opacity(0.9))
                        .frame(width: 90, height: 90)
                } else {
                    Image(imageName)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 120, height: 120)
                }
            }
            .frame(height: 130)
            
            Text(title)
                .font(.system(size: 30, weight: .heavy, design: .rounded))
                .foregroundColor(.white)
                .multilineTextAlignment(.center)
                .lineLimit(2)
                .minimumScaleFactor(0.7)
                .padding(.horizontal, 10)
        }
        .padding(25)
        .frame(maxWidth: .infinity)
        .frame(height: 260)
        .background(cardColor)
        .cornerRadius(40)
        .shadow(color: cardColor.opacity(0.5), radius: 10, x: 0, y: 8)
    }
}
