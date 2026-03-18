import SwiftUI

// MARK: - Simon Game Models

enum SimonGameState {
    case esperandoParaEmpezar
    case turnoDeSimon
    case turnoDelJugador
    case finDelJuego
}

struct SimonButtonData: Identifiable {
    let id: Int
    let color: Color
}

// Estilo de botón que NO encoge al presionar
struct SimonButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .brightness(configuration.isPressed ? 0.1 : 0.0)
    }
}

// MARK: - Vista Principal

struct SimonsView: View {
    
    let buttons: [SimonButtonData] = [
        .init(id: 1, color: .green),
        .init(id: 2, color: .red),
        .init(id: 3, color: .yellow),
        .init(id: 4, color: .blue)
    ]
    
    @State private var gameState: SimonGameState = .esperandoParaEmpezar
    @State private var simonSequence: [Int] = []
    @State private var playerIndex: Int = 0
    @State private var highlightedButtonID: Int? = nil
    @State private var score: Int = 0
    
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                Color.white.ignoresSafeArea()
                
                VStack(spacing: 0) {
                    
                    // 1. ZONA SUPERIOR (Header) - AHORA CON ZSTACK PARA CENTRAR
                    ZStack {
                        
                        // --- CENTRO: PUNTUACIÓN (ESTRELLITA) ---
                        // Al estar suelto en el ZStack, se centra automáticamente
                        HStack(spacing: 15) {
                            Image(systemName: "star.fill")
                                .font(.system(size: 30))
                                .foregroundColor(.yellow)
                                .shadow(color: .orange, radius: 0, x: 2, y: 2)
                            
                            Text("\(score)")
                                .font(.system(size: 50, weight: .heavy, design: .rounded))
                                .foregroundColor(.white)
                        }
                        .padding(.vertical, 12)
                        .padding(.horizontal, 35)
                        .background(
                            Capsule()
                                .fill(Color(red: 0.94, green: 0.35, blue: 0.58)) // Rosa
                                .shadow(color: .black.opacity(0.2), radius: 5, x: 0, y: 5)
                        )
                        
                        // --- DERECHA: INDICADOR DE TURNO ---
                        // Usamos un HStack con Spacer() para empujarlo a la derecha
                        HStack {
                            Spacer()
                            
                            ZStack {
                                if gameState == .turnoDeSimon {
                                    HStack(spacing: 10) {
                                        Image(systemName: "eye.fill")
                                            .font(.system(size: 30))
                                            .foregroundColor(.white)
                                            .shadow(radius: 2)
                                        Text("Observa")
                                            .font(.system(size: 28, weight: .heavy, design: .rounded))
                                            .foregroundColor(.white)
                                    }
                                    .padding(.vertical, 12)
                                    .padding(.horizontal, 25)
                                    .background(
                                        Capsule()
                                            .fill(Color.orange)
                                            .shadow(color: .black.opacity(0.2), radius: 5, x: 0, y: 5)
                                    )
                                    .transition(.scale.combined(with: .opacity))
                                    
                                } else if gameState == .turnoDelJugador {
                                    HStack(spacing: 10) {
                                        Image(systemName: "hand.point.up.left.fill")
                                            .font(.system(size: 30))
                                            .foregroundColor(.white)
                                            .shadow(radius: 2)
                                        Text("Tu Turno")
                                            .font(.system(size: 28, weight: .heavy, design: .rounded))
                                            .foregroundColor(.white)
                                    }
                                    .padding(.vertical, 12)
                                    .padding(.horizontal, 25)
                                    .background(
                                        Capsule()
                                            .fill(Color(red: 0.25, green: 0.77, blue: 0.72))
                                            .shadow(color: .black.opacity(0.2), radius: 5, x: 0, y: 5)
                                    )
                                    .transition(.scale.combined(with: .opacity))
                                }
                            }
                            .animation(.spring(), value: gameState)
                        }
                    }
                    .padding(.horizontal, 30)
                    .padding(.top, geometry.safeAreaInsets.top + 10)
                    .frame(height: 120)
                    
                    Spacer()
                    
                    // 2. TABLERO DE JUEGO (Tamaño Fijo)
                    let boardSize = min(geometry.size.width * 0.85, 600)
                    
                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 20) {
                        ForEach(buttons) { button in
                            Button(action: { playerTapped(buttonID: button.id) }) {
                                Circle()
                                    .fill(button.color)
                                    .shadow(color: button.color.opacity(0.5), radius: 10, x: 0, y: 8)
                                    .overlay(
                                        Circle()
                                            .stroke(Color.white.opacity(0.6), lineWidth: 8)
                                            .padding(4)
                                    )
                                    .brightness(highlightedButtonID == button.id ? 0.3 : 0.0)
                                    .scaleEffect(highlightedButtonID == button.id ? 1.05 : 1.0)
                            }
                            .buttonStyle(SimonButtonStyle())
                            .disabled(gameState != .turnoDelJugador)
                        }
                    }
                    .frame(width: boardSize, height: boardSize)
                    
                    Spacer()
                    
                    // 3. ZONA INFERIOR (Botones)
                    ZStack {
                        if gameState == .esperandoParaEmpezar {
                            Button(action: { startGame() }) {
                                Text("¡Jugar!")
                                    .font(.system(size: 35, weight: .bold, design: .rounded))
                                    .foregroundColor(.white)
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 20)
                                    .background(Color.blue)
                                    .cornerRadius(25)
                                    .shadow(radius: 5)
                            }
                        } else if gameState == .finDelJuego {
                            VStack(spacing: 15) {
                                Text("¡Ups! 🙊")
                                    .font(.title)
                                    .fontWeight(.bold)
                                    .foregroundColor(.gray)
                                
                                Button(action: { startGame() }) {
                                    Text("Intentar de Nuevo")
                                        .font(.system(size: 30, weight: .bold, design: .rounded))
                                        .foregroundColor(.white)
                                        .frame(maxWidth: .infinity)
                                        .padding(.vertical, 18)
                                        .background(Color.orange)
                                        .cornerRadius(25)
                                        .shadow(radius: 5)
                                }
                            }
                        }
                    }
                    .padding(.horizontal, 40)
                    .frame(height: 140)
                    .padding(.bottom, 20)
                }
                
                // Botón Back (Izquierda Superior)
                VStack {
                    HStack {
                        MimicoBackButton()
                            .padding(.leading, 20)
                            .padding(.top, geometry.safeAreaInsets.top + 10)
                        Spacer()
                    }
                    Spacer()
                }
            }
        }
        .navigationBarBackButtonHidden(true)
    }
    
    // --- LÓGICA DEL JUEGO (Sin cambios) ---
    
    func startGame() {
        simonSequence = []
        playerIndex = 0
        score = 0
        gameState = .turnoDeSimon
        startNextRound()
    }

    func startNextRound() {
        let newButtonID = buttons.randomElement()!.id
        simonSequence.append(newButtonID)
        playerIndex = 0
        playSequence()
    }

    func playSequence() {
        gameState = .turnoDeSimon
        let timePerStep = 1.2 - (Double(score) * 0.05)
        let delayReduction = max(0.6, timePerStep)
        var delay: TimeInterval = 0.8

        for (index, buttonID) in simonSequence.enumerated() {
            DispatchQueue.main.asyncAfter(deadline: .now() + delay) {
                withAnimation(.linear(duration: 0.1)) {
                    highlightedButtonID = buttonID
                }
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + delay + (delayReduction * 0.5)) {
                withAnimation(.linear(duration: 0.1)) {
                    highlightedButtonID = nil
                }
                if index == simonSequence.count - 1 {
                    gameState = .turnoDelJugador
                }
            }
            delay += delayReduction
        }
    }

    func playerTapped(buttonID: Int) {
        guard gameState == .turnoDelJugador else { return }
        
        let generator = UIImpactFeedbackGenerator(style: .medium)
        generator.impactOccurred()
        
        withAnimation(.linear(duration: 0.1)) {
            highlightedButtonID = buttonID
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) {
            withAnimation {
                highlightedButtonID = nil
            }
        }
        
        if buttonID == simonSequence[playerIndex] {
            playerIndex += 1
            if playerIndex == simonSequence.count {
                score += 1
                gameState = .turnoDeSimon
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) { startNextRound() }
            }
        } else {
            gameState = .finDelJuego
            let errorGen = UINotificationFeedbackGenerator()
            errorGen.notificationOccurred(.error)
        }
    }
}
