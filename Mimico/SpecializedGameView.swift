import SwiftUI

// MARK: - SpecializedGameView

/// Vista del juego que se especializa en un modo de ejercicio fijo (TextEntry o MultipleChoice),
/// funcionando como una "pantalla diferente" para cada opción.
struct SpecializedGameView: View {
    // Recibe el modo de juego fijo
    let exerciseMode: ExerciseType

    // --- Variables de Estado y Data (Lógica de juego) ---
    @State private var score = 0
    @State private var currentLevel: Level = .basicLetters
    
    // Filtra las señas del nivel actual
    var availableSigns: [SignModel] {
        SignModel.allSigns.filter { $0.level == currentLevel }
    }
    
    // Usamos el ID para forzar la actualización de la vista cuando se cambia el nivel
    @State private var gameID = UUID()
    
    @State private var currentQuestionIndex = 0

    @State private var currentSign: SignModel = SignModel.placeholderSign
    
    
    var body: some View {
        VStack(spacing: 0) {
            
            // Selector de Nivel
            Picker("Nivel", selection: $currentLevel) {
                ForEach(Level.allCases) { level in
                    Text(level.rawValue)
                }
            }
            .pickerStyle(.segmented)
            .padding(.horizontal)
            .padding(.vertical, 5)
            // Color de acento según el modo de juego
            .tint(exerciseMode == .textEntry ? .blue : .purple)
            .onChange(of: currentLevel) {
                resetGame()
            }
            
            // Puntuación y Progreso
            HStack {
                Text("Puntos: \(score)")
                    .font(.title3)
                    .fontWeight(.bold)
                    .foregroundColor(.green)
                
                Spacer()
                
                Text("Pregunta \(currentQuestionIndex + 1)")
                    .font(.title3)
                    .fontWeight(.bold)
                    .foregroundColor(.orange)
            }
            .padding(.horizontal, 30)
            .padding(.vertical, 10)
            .background(Color(white: 0.9))
            .cornerRadius(10)
            .padding(.horizontal)
            .padding(.top, 10)
            
            // Muestra el ejercicio actual (Fijo según 'exerciseMode')
            Group {
                if exerciseMode == .textEntry {
                    TextEntryView(
                        currentSign: currentSign,
                        onNextQuestion: nextQuestion,
                        onAddScore: addScore
                    )
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else {
                    MultipleChoiceView(
                        correctSign: currentSign,
                        allSigns: availableSigns,
                        onNextQuestion: nextQuestion,
                        onAddScore: addScore
                    )
                }
            }
            .id(gameID)
            
            Spacer()
        }
        // Título dinámico según el modo de juego
        .navigationTitle(exerciseMode == .textEntry ? "Modo: Escribir" : "Modo: Múltiple Opción")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear(perform: initializeGame)
        .background(Color(red: 0.95, green: 0.98, blue: 0.98).edgesIgnoringSafeArea(.all))
    }
    
    // --- Lógica del Juego ---
    
    func addScore() {
        score += 1
    }

    func initializeGame() {
        if let firstSign = availableSigns.first {
             currentSign = firstSign
        } else {
             currentSign = SignModel.placeholderSign
        }
    }

    func resetGame() {
        score = 0
        currentQuestionIndex = 0
        
        if let firstSign = availableSigns.first {
             currentSign = firstSign
        } else {
             currentSign = SignModel.placeholderSign
        }
        
        gameID = UUID()
    }
    
    func nextQuestion() {
        guard !availableSigns.isEmpty else { return }

        currentQuestionIndex += 1
        
        let nextIndex = currentQuestionIndex % availableSigns.count
        currentSign = availableSigns[nextIndex]
    }
}

// MARK: - Preview
struct SpecializedGameView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            SpecializedGameView(exerciseMode: .textEntry)
        }
    }
}
