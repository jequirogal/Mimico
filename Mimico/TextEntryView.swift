import SwiftUI

struct TextEntryView: View {
    let currentSign: SignModel
    var onNextQuestion: () -> Void
    var onAddScore: () -> Void
    
    @State private var userAnswer: String = ""
    @State private var showCelebration: Bool = false
    @State private var isError: Bool = false
    
    func checkAnswer() {
        let correctText = currentSign.text.lowercased().trimmingCharacters(in: .whitespacesAndNewlines)
        let userText = userAnswer.lowercased().trimmingCharacters(in: .whitespacesAndNewlines)
        
        if userText == correctText {
            // Correcto
            onAddScore()
            let generator = UINotificationFeedbackGenerator()
            generator.notificationOccurred(.success)
            withAnimation {
                showCelebration = true
            }
        } else {
            // Incorrecto
            let generator = UINotificationFeedbackGenerator()
            generator.notificationOccurred(.error)
            withAnimation {
                isError = true
            }
            // Quitar estado de error después de un momento
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                isError = false
            }
        }
    }
    
    var body: some View {
        ZStack {
            Color.clear // Fondo transparente
            
            VStack(spacing: 40) {
                Text("Escribe qué significa esta seña:")
                    .font(.system(size: 40, weight: .bold, design: .rounded))
                    .foregroundColor(.orange)
                    .padding(.top, 40)
                    .multilineTextAlignment(.center)
                
                Image(currentSign.imageName)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 300, height: 300)
                    .background(Color.white)
                    .cornerRadius(25)
                    .shadow(radius: 10)
                
                TextField("Tu respuesta", text: $userAnswer)
                    .font(.largeTitle)
                    .padding(25)
                    .background(Color(white: 0.95))
                    .cornerRadius(15)
                    .overlay(
                        RoundedRectangle(cornerRadius: 15)
                            .stroke(isError ? Color.red : Color.gray.opacity(0.6), lineWidth: isError ? 4 : 3)
                    )
                    .padding(.horizontal, 50)
                    .autocapitalization(.none)
                    .disableAutocorrection(true)
                    .modifier(Shake(animatableData: isError ? 1 : 0))
                
                Button("Verificar Respuesta") {
                    checkAnswer()
                }
                .buttonStyle(EntryButtonStyle(color: .blue, minHeight: 70))
                .disabled(showCelebration)
                
                Spacer()
            }
            
            // NUEVA ANIMACIÓN
            if showCelebration {
                SuccessCelebrationView(message: "¡Genial!") {
                    userAnswer = ""
                    showCelebration = false
                    onNextQuestion()
                }
                .zIndex(100)
            }
        }
    }
}

struct EntryButtonStyle: ButtonStyle {
    var color: Color
    var minHeight: CGFloat = 50
    
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 30, weight: .bold, design: .rounded))
            .padding()
            .frame(maxWidth: .infinity, minHeight: minHeight)
            .background(color)
            .foregroundColor(.white)
            .cornerRadius(25)
            .padding(.horizontal, 40)
            .scaleEffect(configuration.isPressed ? 0.95 : 1.0)
            .shadow(radius: 5)
    }
}
