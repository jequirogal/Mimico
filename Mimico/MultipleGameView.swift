import SwiftUI

// MARK: - MatchGameView (Modo Emparejamiento)

struct MultipleGameView: View {
    // Definición de las señas para el juego (Abecedario)
    var signs: [SignModel] {
        return SignModel.allSigns.filter { $0.level == .basicLetters }
    }

    // Estados para la lógica del juego
    @State private var words: [SignModel] = []
    @State private var images: [SignModel] = []
    
    // Estado de selección: cuál elemento (palabra o imagen) está seleccionado actualmente
    @State private var selectedWord: SignModel? = nil
    @State private var selectedImage: SignModel? = nil
    
    // Estado de coincidencia: guarda las señas que ya se emparejaron correctamente
    @State private var matchedSigns: Set<SignModel> = []
    
    // Puntuación
    @State private var score: Int = 0
    @State private var showResetButton: Bool = false
    
    // Colores
    let primaryColor = Color(red: 0.25, green: 0.77, blue: 0.72) // Turquesa/Verde
    let accentColor = Color(red: 0.94, green: 0.35, blue: 0.58) // Rosa/Fucsia

    var body: some View {
        VStack(spacing: 20) {
            
            // Puntuación y Título
            HStack {
                Text("Puntos: \(score)")
                    .font(.title)
                    .fontWeight(.bold)
                    .foregroundColor(accentColor)
                
                Spacer()
                
                // Botón de Reinicio (solo si el juego ha terminado)
                if showResetButton {
                    Button("Reiniciar Juego") {
                        resetGame()
                    }
                    .font(.title2)
                    .padding(10)
                    .background(primaryColor)
                    .foregroundColor(.white)
                    .cornerRadius(10)
                }
            }
            .padding(.horizontal, 40)
            .padding(.top, 20)

            // Grid Principal de Matching
            HStack(spacing: 50) {
                
                // COLUMNA IZQUIERDA: PALABRAS/LETRAS
                VStack(spacing: 20) {
                    Text("Letras")
                        .font(.largeTitle)
                        .fontWeight(.heavy)
                        .foregroundColor(.primary)
                    
                    ForEach(words, id: \.id) { sign in
                        // Tarjeta de Letra
                        LetterCard(sign: sign, isSelected: selectedWord == sign)
                            .onTapGesture {
                                if !matchedSigns.contains(sign) {
                                    handleWordSelection(sign: sign)
                                }
                            }
                            // Oculta las letras ya emparejadas
                            .opacity(matchedSigns.contains(sign) ? 0.0 : 1.0)
                            .animation(.easeIn(duration: 0.3), value: matchedSigns)
                    }
                }
                .frame(maxWidth: .infinity)

                // Separador
                Divider()
                    .frame(width: 5)
                    .background(Color.gray.opacity(0.3))

                // COLUMNA DERECHA: IMÁGENES
                VStack(spacing: 20) {
                    Text("Señas")
                        .font(.largeTitle)
                        .fontWeight(.heavy)
                        .foregroundColor(.primary)

                    ForEach(images, id: \.id) { sign in
                        // Tarjeta de Imagen
                        ImageCard(sign: sign, isSelected: selectedImage == sign)
                            .onTapGesture {
                                if !matchedSigns.contains(sign) {
                                    handleImageSelection(sign: sign)
                                }
                            }
                            // Oculta las imágenes ya emparejadas
                            .opacity(matchedSigns.contains(sign) ? 0.0 : 1.0)
                            .animation(.easeIn(duration: 0.3), value: matchedSigns)
                    }
                }
                .frame(maxWidth: .infinity)
            }
            .padding(40)
            
            Spacer()
        }
        .onAppear(perform: resetGame)
        .navigationTitle("Jugar: Abecedario - Emparejamiento")
        .navigationBarTitleDisplayMode(.inline)
        .background(Color.white.edgesIgnoringSafeArea(.all))
    }

    // --- LÓGICA DE MANEJO DE SELECCIÓN ---
    
    private func handleWordSelection(sign: SignModel) {
        // Si la misma palabra ya estaba seleccionada, la deselecciona
        if selectedWord == sign {
            selectedWord = nil
            return
        }
        
        selectedWord = sign
        checkForMatch()
    }

    private func handleImageSelection(sign: SignModel) {
        // Si la misma imagen ya estaba seleccionada, la deselecciona
        if selectedImage == sign {
            selectedImage = nil
            return
        }
        
        selectedImage = sign
        checkForMatch()
    }

    private func checkForMatch() {
        guard let word = selectedWord, let image = selectedImage else {
            // Necesita una palabra Y una imagen seleccionadas
            return
        }
        
        if word.text == image.text {
            // ¡Coincidencia Correcta!
            matchedSigns.insert(word)
            selectedWord = nil
            selectedImage = nil
            score += 1
            
            if matchedSigns.count == words.count {
                showResetButton = true
            }
            
        } else {
            // Coincidencia Incorrecta: Deselecciona ambas después de un breve retraso visual
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                selectedWord = nil
                selectedImage = nil
            }
        }
    }
    
    // --- LÓGICA DE INICIO Y REINICIO ---
    
    func resetGame() {
        // Limita a las primeras 6 señas para un juego manejable en pantalla
        let subsetSigns = signs.shuffled().prefix(6).map { $0 }
        
        words = subsetSigns
        images = subsetSigns.shuffled() // Baraja las imágenes
        
        selectedWord = nil
        selectedImage = nil
        matchedSigns = []
        score = 0
        showResetButton = false
    }
}

// MARK: - Componentes de Tarjeta de Juego

/// Tarjeta para mostrar la Letra o Palabra
struct LetterCard: View {
    let sign: SignModel
    let isSelected: Bool
    
    var body: some View {
        Text(sign.text)
            .font(.system(size: 40, weight: .heavy)) // Letra Grande
            .frame(maxWidth: .infinity, minHeight: 120) // Altura Fija Grande
            .background(isSelected ? Color.yellow.opacity(0.5) : Color.white) // Resaltar selección
            .foregroundColor(.primary)
            .cornerRadius(15)
            .shadow(radius: 5)
            .overlay(
                RoundedRectangle(cornerRadius: 15)
                    .stroke(isSelected ? Color.yellow : Color.gray.opacity(0.3), lineWidth: 5)
            )
            .padding(.horizontal, 10)
    }
}

/// Tarjeta para mostrar la Imagen (Seña)
struct ImageCard: View {
    let sign: SignModel
    let isSelected: Bool
    
    var body: some View {
        Image(sign.imageName)
            .resizable()
            .scaledToFit()
            .frame(maxWidth: .infinity, minHeight: 120) // Altura Fija Grande
            .padding(10)
            .background(isSelected ? Color.yellow.opacity(0.5) : Color.white) // Resaltar selección
            .cornerRadius(15)
            .shadow(radius: 5)
            .overlay(
                RoundedRectangle(cornerRadius: 15)
                    .stroke(isSelected ? Color.yellow : Color.gray.opacity(0.3), lineWidth: 5)
            )
            .padding(.horizontal, 10)
    }
}
