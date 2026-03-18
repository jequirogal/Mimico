import SwiftUI

// MARK: - Efectos y Componentes de Diseño

// Efecto "Shake" para errores (Mantener)
struct Shake: GeometryEffect {
    var amount: CGFloat = 10
    var shakesPerUnit = 3
    var animatableData: CGFloat

    func effectValue(size: CGSize) -> ProjectionTransform {
        let translation = amount * sin(animatableData * .pi * CGFloat(shakesPerUnit))
        return ProjectionTransform(CGAffineTransform(translationX: translation, y: 0))
    }
}

// MARK: - Confeti Clásico (Mantener por si acaso)
struct ConfettiView: View {
    @State private var animate = false
    var body: some View {
        ZStack {
            ForEach(0..<20) { _ in
                Circle()
                    .fill(Color(red: .random(in: 0...1), green: .random(in: 0...1), blue: .random(in: 0...1)))
                    .frame(width: 15, height: 15)
                    .offset(x: .random(in: -200...200), y: .random(in: -300...300))
                    .opacity(animate ? 0 : 1)
                    .scaleEffect(animate ? 0.1 : 1)
            }
        }
        .onAppear { withAnimation(.easeOut(duration: 2.0)) { animate = true } }
    }
}

// MARK: - BOTÓN DE REGRESO
struct MimicoBackButton: View {
    @Environment(\.dismiss) var dismiss

    var body: some View {
        Button(action: {
            dismiss()
        }) {
            Image(systemName: "arrow.turn.up.left")
                .font(.system(size: 24, weight: .black))
                .foregroundColor(.white)
                .frame(width: 50, height: 50)
                .background(Color(red: 0.94, green: 0.35, blue: 0.58))
                .cornerRadius(25)
            
        }
        .padding(.leading, 10)
        .padding(.top, 5)
    }
}

// MARK: - FONDO: "Sueño de Colores" (Difuminado)
struct PlayfulBackgroundView: View {
    private let shapes: [BackgroundShapeData] = (0..<12).map { _ in BackgroundShapeData() }

    var body: some View {
        GeometryReader { geometry in
            ZStack {
                Color(red: 0.98, green: 0.98, blue: 0.99).ignoresSafeArea()
                
                ForEach(shapes) { shape in
                    Circle()
                        .fill(shape.color)
                        .frame(width: shape.size, height: shape.size)
                        .position(
                            x: shape.xPercent * geometry.size.width,
                            y: shape.yPercent * geometry.size.height
                        )
                        .blur(radius: 50)
                        .scaleEffect(1.2)
                }
            }
        }
        .ignoresSafeArea()
    }
}

struct BackgroundShapeData: Identifiable {
    let id = UUID()
    let xPercent = Double.random(in: 0...1)
    let yPercent = Double.random(in: 0...1)
    let size = CGFloat.random(in: 150...300)
    let color = [
        Color(red: 0.25, green: 0.77, blue: 0.72).opacity(0.3),
        Color(red: 0.94, green: 0.35, blue: 0.58).opacity(0.3),
        Color(red: 0.99, green: 0.76, blue: 0.29).opacity(0.3),
        Color(red: 0.53, green: 0.44, blue: 0.82).opacity(0.3),
        Color(red: 0.2, green: 0.5, blue: 0.9).opacity(0.2)
    ].randomElement()!
}

// MARK: - NUEVA ANIMACIÓN DE ÉXITO "SUPER POP" 💥🎉

struct SuccessCelebrationView: View {
    var message: String = "¡Muy Bien!"
    var onDismiss: (() -> Void)? = nil
    
    @State private var scale: CGFloat = 0.1
    @State private var rotation: Double = -180
    @State private var opacity: Double = 0.0
    @State private var showParticles = false
    
    var body: some View {
        ZStack {
            // 1. Fondo oscurecido para resaltar la acción
            Color.black.opacity(0.4)
                .ignoresSafeArea()
                .transition(.opacity)
            
            // 2. Explosión de Confeti Dinámico
            if showParticles {
                ConfettiExplosion()
            }
            
            // 3. Insignia Central (Trofeo/Estrella)
            VStack(spacing: 20) {
                ZStack {
                    // Resplandor trasero
                    Circle()
                        .fill(Color.yellow.opacity(0.6))
                        .frame(width: 220, height: 220)
                        .blur(radius: 20)
                        .scaleEffect(scale * 1.1)
                    
                    // Fondo blanco del icono
                    Circle()
                        .fill(Color.white)
                        .frame(width: 180, height: 180)
                        .shadow(color: .black.opacity(0.2), radius: 10, x: 0, y: 10)
                    
                    // Icono Principal
                    Image(systemName: "star.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 100, height: 100)
                        .foregroundColor(.yellow)
                        .shadow(color: .orange, radius: 0, x: 4, y: 4)
                        // Decoración extra
                        .overlay(
                            Image(systemName: "sparkles")
                                .font(.largeTitle)
                                .foregroundColor(.orange)
                                .offset(x: 35, y: -35)
                        )
                }
                .rotationEffect(.degrees(rotation)) // Giro al aparecer
                
                // Mensaje Grande
                Text(message)
                    .font(.system(size: 50, weight: .heavy, design: .rounded))
                    .foregroundColor(.white)
                    .shadow(color: .black.opacity(0.3), radius: 2, x: 2, y: 2)
                    .scaleEffect(scale)
            }
            .scaleEffect(scale)
            .opacity(opacity)
        }
        .onAppear {
            // Secuencia de Animación: Entrada con rebote fuerte
            withAnimation(.spring(response: 0.6, dampingFraction: 0.5, blendDuration: 0)) {
                scale = 1.0
                rotation = 0
                opacity = 1.0
            }
            
            showParticles = true
            
            // Feedback háptico
            let generator = UINotificationFeedbackGenerator()
            generator.notificationOccurred(.success)
            
            // Cerrar automáticamente
            if let onDismiss = onDismiss {
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.2) {
                    // Animación de salida
                    withAnimation(.easeIn(duration: 0.3)) {
                        scale = 0.1
                        opacity = 0
                    }
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                        onDismiss()
                    }
                }
            }
        }
    }
}

// Sistema de Partículas (Explosión)
struct ConfettiExplosion: View {
    @State private var isAnimating = false
    let colors: [Color] = [.red, .blue, .green, .yellow, .orange, .purple, .pink, .cyan]
    
    var body: some View {
        ZStack {
            // Generamos 80 partículas
            ForEach(0..<80, id: \.self) { _ in
                ConfettiPiece(color: colors.randomElement()!, isAnimating: isAnimating)
            }
        }
        .onAppear {
            isAnimating = true
        }
    }
}

struct ConfettiPiece: View {
    let color: Color
    var isAnimating: Bool
    
    // Posición final aleatoria (explosión hacia afuera)
    @State private var xEnd: CGFloat = CGFloat.random(in: -400...400)
    @State private var yEnd: CGFloat = CGFloat.random(in: -400...400)
    // Rotación y escala aleatoria
    @State private var rotation: Double = Double.random(in: 0...720)
    @State private var scale: CGFloat = CGFloat.random(in: 0.5...1.5)
    // Forma aleatoria
    let shapeName = ["star.fill", "circle.fill", "triangle.fill", "heart.fill", "diamond.fill"].randomElement()!
    
    var body: some View {
        Image(systemName: shapeName)
            .foregroundColor(color)
            .font(.system(size: CGFloat.random(in: 15...25)))
            // Empieza pequeño en el centro, crece y se mueve
            .scaleEffect(isAnimating ? scale : 0.1)
            .offset(x: isAnimating ? xEnd : 0, y: isAnimating ? yEnd : 0)
            .rotationEffect(.degrees(isAnimating ? rotation : 0))
            // Se desvanece al final del viaje
            .opacity(isAnimating ? 0 : 1)
            .animation(
                .easeOut(duration: Double.random(in: 1.5...3.0)),
                value: isAnimating
            )
    }
}


