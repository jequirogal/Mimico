import SwiftUI

// MARK: - GameMode Enum (Definición del selector)

enum AbecedarioGameMode: String, CaseIterable, Identifiable {
    case multipleChoice = "Opción Múltiple"
    case matching = "Emparejamiento (Match)"
    var id: String { self.rawValue }
}

// MARK: - AbecedarioGameSelectionView (Selector de Modo)

struct AbecedarioGameSelectionView: View {
    
    @State private var selectedMode: AbecedarioGameMode = .multipleChoice
    
    let accentColor = Color(red: 0.25, green: 0.77, blue: 0.72) // Turquesa/Verde

    var body: some View {
        VStack(spacing: 40) {
            
            // Selector de Modo (Picker)
            VStack {
                Text("Selecciona el Modo de Juego:")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .padding(.bottom, 10)
                
                Picker("Modo de Juego", selection: $selectedMode) {
                    ForEach(AbecedarioGameMode.allCases) { mode in
                        Text(mode.rawValue)
                    }
                }
                .pickerStyle(SegmentedPickerStyle())
                .scaleEffect(1.2) // Haz el picker más grande para niños
                .padding(.horizontal, 50)
                .tint(accentColor)
            }
            .padding(.top, 40)
            
            // Botón de Inicio del Juego
            NavigationLink(destination: destinationView) {
                Text("¡Comenzar a Jugar!")
                    .font(.system(size: 45, weight: .heavy))
                    .padding(30)
                    .frame(maxWidth: 500)
                    .background(accentColor)
                    .foregroundColor(.white)
                    .cornerRadius(25)
                    .shadow(radius: 10, x: 0, y: 5)
            }
            .buttonStyle(PlainButtonStyle())

            Spacer()
        }
        .navigationTitle("Jugar: Abecedario")
        .navigationBarTitleDisplayMode(.inline)
        .background(Color.white.edgesIgnoringSafeArea(.all))
    }
    
    // Vista de Destino (Decide a dónde navegar)
    @ViewBuilder
    var destinationView: some View {
        switch selectedMode {
        case .multipleChoice:
            // ContentView fue el juego de Opción Múltiple forzado
            ContentView(initialLevel: .basicLetters)
        case .matching:
            // La nueva vista de Emparejamiento
            MultipleGameView()
        }
    }
}
