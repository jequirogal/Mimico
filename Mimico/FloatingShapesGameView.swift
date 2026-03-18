import SwiftUI
import Combine

// MARK: - Modelos (Sin cambios)
struct FloatingShape: Identifiable {
    let id = UUID()
    let iconName: String
    let color: Color
    let size: CGFloat
    let startX: CGFloat
    let endX: CGFloat
    let duration: Double
    let rotationSpeed: Double
}

enum FloatingGameState {
    case playing
    case won
    case lost
}

// MARK: - Vista Principal del Juego

struct FloatingShapesGameView: View {
    @Environment(\.dismiss) var dismiss // Para volver al menú
    
    // --- ESTADOS DEL JUEGO ---
    @State private var activeShapes: [FloatingShape] = []
    @State private var score: Int = 50
    @State private var targetShapeIcon: String = "star.fill"
    @State private var gameState: FloatingGameState = .playing
    
    // Temporizadores
    let shapeSpawner = Timer.publish(every: 0.7, on: .main, in: .common).autoconnect()
    let targetChanger = Timer.publish(every: 10.0, on: .main, in: .common).autoconnect()
    
    let shapeOptions = ["circle.fill", "star.fill", "square.fill", "heart.fill", "triangle.fill", "hexagon.fill", "diamond.fill", "cloud.fill"]
    let colors: [Color] = [.red, .blue, .green, .yellow, .orange, .purple, .cyan, .pink, Color(red: 0.25, green: 0.77, blue: 0.72)]
    
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                // 1. Fondo Estático
                LinearGradient(gradient: Gradient(colors: [Color.white, Color(red: 0.92, green: 0.96, blue: 1.0)]), startPoint: .top, endPoint: .bottom)
                    .ignoresSafeArea()
                
                // 2. Juego Activo
                if gameState == .playing {
                    ZStack {
                        ForEach(activeShapes) { shape in
                            FloatingShapeView(
                                shape: shape,
                                isTarget: shape.iconName == targetShapeIcon,
                                onSuccess: { handleSuccess() },
                                onFail: { handleFail() },
                                onDisappear: { removeShape(id: shape.id) }
                            )
                        }
                    }
                    
                    // HUD
                    VStack {
                        HStack(spacing: 20) {
                            HStack(spacing: 15) {
                                Text("Busca:")
                                    .font(.system(size: 28, weight: .bold, design: .rounded))
                                    .foregroundColor(.gray)
                                Image(systemName: targetShapeIcon)
                                    .resizable().scaledToFit().frame(width: 70, height: 70)
                                    .foregroundColor(.orange)
                                    .shadow(color: .orange.opacity(0.5), radius: 5)
                                    .id(targetShapeIcon)
                                    .transition(.scale.combined(with: .opacity))
                            }
                            .padding(15)
                            .background(Color.white.opacity(0.9))
                            .cornerRadius(30)
                            .shadow(radius: 5)
                            
                            Spacer()
                            
                            HStack(spacing: 10) {
                                Image(systemName: "star.fill").font(.system(size: 40)).foregroundColor(.yellow).shadow(radius: 2)
                                Text("\(score)")
                                    .font(.system(size: 50, weight: .heavy, design: .rounded))
                                    .foregroundColor(score < 30 ? .red : .blue) // Rojo si estás bajo
                                    .contentTransition(.numericText(value: Double(score)))
                            }
                            .padding(15)
                            .background(Color.white.opacity(0.9))
                            .cornerRadius(30)
                            .shadow(radius: 5)
                        }
                        .padding(.horizontal, 30)
                        
                        // CORRECCIÓN: Usamos la zona segura para bajar el HUD un poco también
                        .padding(.top, geometry.safeAreaInsets.top + 10)
                        .padding(.leading, 80) // Espacio para botón Back
                        Spacer()
                    }
                }
                
                // 3. Pantallas de Fin de Juego
                if gameState == .won {
                    ResultOverlay(
                        title: "¡Felicidades! 🎉",
                        message: "¡Llegaste a 200 puntos!",
                        color: .green,
                        onRetry: resetGame,
                        onMenu: { dismiss() }
                    )
                } else if gameState == .lost {
                    ResultOverlay(
                        title: "¡Oh no! 😢",
                        message: "Te quedaste sin puntos.",
                        color: .red,
                        onRetry: resetGame,
                        onMenu: { dismiss() }
                    )
                }
                
                // 4. Botón de Regreso (CORREGIDO)
                VStack {
                    HStack {
                        MimicoBackButton()
                            .padding(.leading, 20)
                            // AQUÍ ESTÁ LA CORRECCIÓN CLAVE:
                            .padding(.top, geometry.safeAreaInsets.top + 10)
                        Spacer()
                    }
                    Spacer()
                }
            }
            .onReceive(shapeSpawner) { _ in
                if gameState == .playing { spawnShape(in: geometry.size) }
            }
            .onReceive(targetChanger) { _ in
                if gameState == .playing { changeTarget() }
            }
        }
        .navigationBarBackButtonHidden(true)
    }
    
    // --- Lógica del Juego ---
    
    func handleSuccess() {
        score += 10
        let generator = UIImpactFeedbackGenerator(style: .medium)
        generator.impactOccurred()
        
        if score >= 200 {
            withAnimation { gameState = .won }
        }
    }
    
    func handleFail() {
        score -= 10
        let generator = UINotificationFeedbackGenerator()
        generator.notificationOccurred(.error)
        
        if score <= 0 {
            score = 0
            withAnimation { gameState = .lost }
        }
    }
    
    func resetGame() {
        score = 50
        activeShapes.removeAll()
        targetShapeIcon = "star.fill"
        withAnimation { gameState = .playing }
    }
    
    func spawnShape(in size: CGSize) {
        guard activeShapes.count < 12 else { return }
        let icon = shapeOptions.randomElement()!
        let finalIcon = (Double.random(in: 0...1) < 0.4) ? targetShapeIcon : icon
        
        let newShape = FloatingShape(
            iconName: finalIcon,
            color: colors.randomElement()!,
            size: CGFloat.random(in: 70...120),
            startX: CGFloat.random(in: 50...(size.width - 50)),
            endX: CGFloat.random(in: 50...(size.width - 50)),
            duration: Double.random(in: 4.0...7.0),
            rotationSpeed: Double.random(in: -100...100)
        )
        activeShapes.append(newShape)
    }
    
    func changeTarget() {
        withAnimation(.spring()) {
            var newTarget = shapeOptions.randomElement()!
            while newTarget == targetShapeIcon { newTarget = shapeOptions.randomElement()! }
            targetShapeIcon = newTarget
        }
    }
    
    func removeShape(id: UUID) {
        if let index = activeShapes.firstIndex(where: { $0.id == id }) {
            activeShapes.remove(at: index)
        }
    }
}

// Componentes de Resultado y ShapeView (se mantienen igual)
struct ResultOverlay: View {
    let title: String
    let message: String
    let color: Color
    let onRetry: () -> Void
    let onMenu: () -> Void
    
    var body: some View {
        ZStack {
            Color.black.opacity(0.4).ignoresSafeArea()
            
            VStack(spacing: 30) {
                Text(title)
                    .font(.system(size: 60, weight: .heavy, design: .rounded))
                    .foregroundColor(color)
                    .shadow(radius: 2)
                
                Text(message)
                    .font(.title)
                    .fontWeight(.bold)
                    .foregroundColor(.gray)
                
                HStack(spacing: 40) {
                    Button(action: onRetry) {
                        VStack {
                            Image(systemName: "arrow.clockwise.circle.fill")
                                .font(.system(size: 60))
                            Text("Jugar de nuevo")
                                .font(.headline)
                        }
                        .foregroundColor(.blue)
                    }
                    
                    Button(action: onMenu) {
                        VStack {
                            Image(systemName: "house.circle.fill")
                                .font(.system(size: 60))
                            Text("Menú")
                                .font(.headline)
                        }
                        .foregroundColor(.orange)
                    }
                }
                .padding(.top, 20)
            }
            .padding(50)
            .background(Color.white)
            .cornerRadius(40)
            .shadow(radius: 20)
            .transition(.scale)
        }
    }
}

struct FloatingShapeView: View {
    let shape: FloatingShape
    let isTarget: Bool
    let onSuccess: () -> Void
    let onFail: () -> Void
    let onDisappear: () -> Void
    
    @State private var offset: CGFloat = 0
    @State private var xOffset: CGFloat = 0
    @State private var rotation: Double = 0
    @State private var isPopped: Bool = false
    
    var body: some View {
        GeometryReader { geo in
            if !isPopped {
                Image(systemName: shape.iconName)
                    .resizable()
                    .scaledToFit()
                    .frame(width: shape.size, height: shape.size)
                    .foregroundColor(shape.color)
                    .shadow(color: shape.color.opacity(0.4), radius: 8, x: 4, y: 4)
                    .overlay(
                        Circle().stroke(Color.white.opacity(0.3), lineWidth: 2).blur(radius: 1).offset(x: -shape.size * 0.1, y: -shape.size * 0.1)
                    )
                    .rotationEffect(.degrees(rotation))
                    .position(x: shape.startX + xOffset, y: geo.size.height + shape.size + offset)
                    .onAppear {
                        withAnimation(.linear(duration: shape.duration)) {
                            offset = -(geo.size.height + shape.size * 3)
                            xOffset = shape.endX - shape.startX
                            rotation = shape.rotationSpeed
                        }
                        DispatchQueue.main.asyncAfter(deadline: .now() + shape.duration) { if !isPopped { onDisappear() } }
                    }
                    .onTapGesture {
                        if isTarget {
                            withAnimation(.easeOut(duration: 0.2)) { isPopped = true }
                            onSuccess()
                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) { onDisappear() }
                        } else {
                            onFail()
                        }
                    }
                    .transition(.scale(scale: 2.0).combined(with: .opacity))
            }
        }
    }
}
