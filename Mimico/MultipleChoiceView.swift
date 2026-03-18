import SwiftUI

struct MultipleChoiceView: View {
    let correctSign: SignModel
    let allSigns: [SignModel]
    
    // NUEVA PROPIEDAD: Determina si es el modo inverso (Imagen -> Texto)
    var isReverseMode: Bool = false
    
    var onNextQuestion: () -> Void
    var onAddScore: () -> Void
    
    @State private var options: [SignModel] = []
    @State private var selectedOption: SignModel? = nil
    @State private var showCelebration = false
    @State private var attempts: Int = 0
    
    func generateQuestion() {
        let incorrectOptions = allSigns.filter { $0 != correctSign }.shuffled()
        let neededOptions = min(3, incorrectOptions.count)
        var finalOptions = Array(incorrectOptions.prefix(neededOptions))
        finalOptions.append(correctSign)
        options = finalOptions.shuffled()
        
        selectedOption = nil
        showCelebration = false
    }
    
    func handleSelection(_ sign: SignModel) {
        selectedOption = sign
        
        if sign == correctSign {
            onAddScore()
            let generator = UINotificationFeedbackGenerator()
            generator.notificationOccurred(.success)
            
            withAnimation {
                showCelebration = true
            }
        } else {
            withAnimation {
                attempts += 1
            }
            let generator = UINotificationFeedbackGenerator()
            generator.notificationOccurred(.error)
        }
    }
    
    var body: some View {
        ZStack {
            Color.clear
            
            VStack(spacing: 20) {
                
                // 1. PREGUNTA (Cambia según el modo)
                VStack(spacing: 15) {
                    Text(isReverseMode ? "¿Qué significa esta seña?" : "Encuentra la seña de:")
                        .font(.system(.title, design: .rounded))
                        .foregroundColor(.gray)
                    
                    if isReverseMode {
                        // MODO INVERSO: Muestra la IMAGEN como pregunta
                        Image(correctSign.imageName)
                            .resizable()
                            .scaledToFit()
                            .frame(height: 220)
                            .background(Color.white)
                            .cornerRadius(20)
                            .shadow(radius: 5)
                            .transition(.scale)
                    } else {
                        // MODO NORMAL: Muestra el TEXTO como pregunta
                        Text(correctSign.text)
                            .font(.system(size: 80, weight: .black, design: .rounded))
                            .foregroundColor(Color(red: 0.25, green: 0.77, blue: 0.72))
                            .scaleEffect(1.1)
                            .shadow(radius: 1)
                            .transition(.scale)
                    }
                }
                .padding(.top)
                
                Spacer()
                
                // 2. OPCIONES (Cambia según el modo)
                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 30) {
                    ForEach(options, id: \.self) { sign in
                        Button(action: { handleSelection(sign) }) {
                            ZStack {
                                RoundedRectangle(cornerRadius: 30)
                                    .fill(cardColor(for: sign))
                                    .shadow(color: .black.opacity(0.1), radius: 5, x: 0, y: 5)
                                
                                if isReverseMode {
                                    // MODO INVERSO: Opciones son TEXTO
                                    Text(sign.text)
                                        .font(.system(size: 40, weight: .heavy, design: .rounded))
                                        .foregroundColor(textColor(for: sign))
                                        .minimumScaleFactor(0.5)
                                        .padding()
                                } else {
                                    // MODO NORMAL: Opciones son IMAGENES
                                    Image(sign.imageName)
                                        .resizable()
                                        .scaledToFit()
                                        .padding(10)
                                }
                            }
                            .frame(height: 200) // Altura uniforme
                            .modifier(Shake(animatableData: (selectedOption == sign && sign != correctSign) ? CGFloat(attempts) : 0))
                        }
                        .disabled(showCelebration)
                    }
                }
                .padding(.horizontal, 40)
                
                Spacer()
            }
            
            if showCelebration {
                SuccessCelebrationView(message: "¡Correcto!") {
                    onNextQuestion()
                }
                .zIndex(100)
            }
        }
        .onAppear(perform: generateQuestion)
        .onChange(of: correctSign) { generateQuestion() }
    }
    
    // Lógica de color de fondo para las tarjetas
    func cardColor(for sign: SignModel) -> Color {
        if let selected = selectedOption, selected == sign {
            return sign == correctSign ? Color.green.opacity(0.2) : Color.red.opacity(0.2)
        }
        return Color.white
    }
    
    // Lógica de color de texto (Solo para modo inverso)
    func textColor(for sign: SignModel) -> Color {
        if let selected = selectedOption, selected == sign {
            return sign == correctSign ? .green : .red
        }
        return .black
    }
}
