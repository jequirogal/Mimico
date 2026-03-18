import SwiftUI

struct ContentView: View {
    let initialLevel: Level?
    
    @State private var score = 0
    @State private var currentLevel: Level
    @State private var questionOrder: [SignModel] = []
    @State private var gameID = UUID()
    @State private var currentQuestionIndex = 0
    @State private var currentSign: SignModel = SignModel.placeholderSign
    
    init(initialLevel: Level? = nil) {
        self.initialLevel = initialLevel
        _currentLevel = State(initialValue: initialLevel ?? .basicLetters)
    }
    
    var availableSigns: [SignModel] {
        SignModel.allSigns.filter { $0.level == currentLevel }
    }
    
    // LÓGICA ACTUALIZADA: Rotación de 3 tipos de juegos
    var currentExerciseType: ExerciseType {
        let remainder = currentQuestionIndex % 3
        if remainder == 0 {
            return .multipleChoice // 1. Texto -> Imágenes
        } else if remainder == 1 {
            return .matching       // 2. Match
        } else {
            return .reverseChoice  // 3. Imagen -> Textos (NUEVO)
        }
    }
    
    var isLevelSelectionDisabled: Bool {
        return initialLevel != nil
    }
    
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                PlayfulBackgroundView()
                
                VStack(spacing: 20) {
                    // HUD
                    HStack(alignment: .center) {
                        HStack(spacing: 10) {
                            Image(systemName: "star.fill")
                                .foregroundColor(.yellow)
                                .font(.system(size: 30))
                                .shadow(color: .orange, radius: 0, x: 1, y: 1)
                            
                            Text("\(score)")
                                .font(.system(size: 45, weight: .heavy, design: .rounded))
                                .foregroundColor(Color(red: 0.25, green: 0.77, blue: 0.72))
                        }
                        .padding(.vertical, 10)
                        .padding(.horizontal, 25)
                        .background(Color.white)
                        .cornerRadius(30)
                        .shadow(color: .black.opacity(0.1), radius: 5, x: 0, y: 5)
                        
                        Spacer()
                        
                        HStack(spacing: 10) {
                            Text("Pregunta")
                                .font(.system(size: 18, weight: .bold, design: .rounded))
                                .foregroundColor(.gray)
                            
                            Text("\(currentQuestionIndex + 1)")
                                .font(.system(size: 35, weight: .heavy, design: .rounded))
                                .foregroundColor(Color(red: 0.94, green: 0.35, blue: 0.58))
                        }
                        .padding(.vertical, 10)
                        .padding(.horizontal, 25)
                        .background(Color.white)
                        .cornerRadius(30)
                        .shadow(color: .black.opacity(0.1), radius: 5, x: 0, y: 5)
                    }
                    .padding(.horizontal, 30)
                    .padding(.top, 10)
                    
                    // Área de Juego
                    ZStack {
                        RoundedRectangle(cornerRadius: 40)
                            .fill(Color.white.opacity(0.6))
                            .shadow(color: .black.opacity(0.05), radius: 10, x: 0, y: 5)
                        
                        Group {
                            if currentExerciseType == .matching {
                                // Juego de Matching
                                MatchGameView(
                                    onNextQuestion: nextQuestion,
                                    onAddScore: addScore,
                                    availableSigns: availableSigns
                                )
                            } else {
                                // Juego de Opción Múltiple (Normal o Inverso)
                                MultipleChoiceView(
                                    correctSign: currentSign,
                                    allSigns: availableSigns,
                                    // Pasamos true si es el modo reverso
                                    isReverseMode: currentExerciseType == .reverseChoice,
                                    onNextQuestion: nextQuestion,
                                    onAddScore: addScore
                                )
                            }
                        }
                        .id(gameID)
                        .padding(20)
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 20)
                    .frame(maxWidth: 900)
                }
            }
        }
        .navigationTitle(isLevelSelectionDisabled ? currentLevel.rawValue : "Modo Mixto")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear(perform: initializeGame)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                MimicoBackButton()
            }
        }
    }
    
    func addScore() {
        withAnimation(.spring(response: 0.3, dampingFraction: 0.5)) {
            score += 1
        }
    }

    func initializeGame() { resetGame() }

    func resetGame() {
        score = 0
        currentQuestionIndex = 0
        questionOrder = availableSigns.shuffled()
        if let firstSign = questionOrder.first { currentSign = firstSign }
        else { currentSign = SignModel.placeholderSign }
        gameID = UUID()
    }
    
    func nextQuestion() {
        guard !availableSigns.isEmpty else { resetGame(); return }
        withAnimation {
            currentQuestionIndex += 1
            // Determinar la siguiente pregunta basada en el NUEVO ciclo de 3
            let nextExercise = (currentQuestionIndex % 3)
            
            // Solo necesitamos actualizar 'currentSign' si NO es Matching
            // (Matching maneja sus propios signos internamente)
            if nextExercise != 1 { // 0 es normal, 2 es reverso
                let nextIndex = currentQuestionIndex % questionOrder.count
                currentSign = questionOrder[nextIndex]
            }
            
            gameID = UUID()
        }
    }
}
