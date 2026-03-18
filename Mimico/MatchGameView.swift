import SwiftUI

struct MatchGameView: View {
    var onNextQuestion: () -> Void
    var onAddScore: () -> Void
    var availableSigns: [SignModel]
    
    @State private var leftItems: [SignModel] = []
    @State private var rightItems: [SignModel] = []
    
    @State private var selectedLeft: SignModel? = nil
    @State private var selectedRight: SignModel? = nil
    
    @State private var matchedPairs: Set<UUID> = []
    @State private var showSuccessOverlay = false
    
    var body: some View {
        ZStack {
            Color.clear
            
            VStack(spacing: 10) {
                HStack {
                    Text("Une las parejas")
                        .font(.system(.title, design: .rounded, weight: .heavy))
                        .foregroundColor(Color(red: 0.31, green: 0.35, blue: 0.53))
                    Spacer()
                }
                .padding(.horizontal, 30)
                .padding(.top, 20)
                
                Text("Toca una letra y luego su seña")
                    .font(.system(.body, design: .rounded))
                    .foregroundColor(.gray)
                    .padding(.bottom, 10)
                
                HStack(spacing: 40) {
                    VStack(spacing: 25) {
                        ForEach(leftItems, id: \.id) { sign in
                            MatchCard(
                                content: .text(sign.text),
                                state: getCardState(sign, isLeft: true)
                            )
                            .onTapGesture { handleTap(sign, isLeft: true) }
                            .opacity(matchedPairs.contains(sign.id) ? 0.3 : 1.0)
                            .disabled(matchedPairs.contains(sign.id))
                        }
                    }
                    .frame(maxWidth: .infinity)
                    
                    VStack(spacing: 25) {
                        ForEach(rightItems, id: \.id) { sign in
                            MatchCard(
                                content: .image(sign.imageName),
                                state: getCardState(sign, isLeft: false)
                            )
                            .onTapGesture { handleTap(sign, isLeft: false) }
                            .opacity(matchedPairs.contains(sign.id) ? 0.3 : 1.0)
                            .disabled(matchedPairs.contains(sign.id))
                        }
                    }
                    .frame(maxWidth: .infinity)
                }
                .padding(.horizontal, 30)
                .padding(.bottom, 30)
                
                Spacer()
            }
            
            // NUEVA ANIMACIÓN AL FINALIZAR
            if showSuccessOverlay {
                SuccessCelebrationView(message: "¡Ganaste!") {
                    onNextQuestion()
                }
                .zIndex(100)
            }
        }
        .onAppear(perform: setupGame)
        .onChange(of: availableSigns.count) { setupGame() }
    }
    
    func setupGame() {
        let maxItems = 4
        let subset = availableSigns.shuffled().prefix(maxItems)
        leftItems = Array(subset).shuffled()
        rightItems = Array(subset).shuffled()
        matchedPairs = []
        selectedLeft = nil
        selectedRight = nil
        showSuccessOverlay = false
    }
    
    func handleTap(_ sign: SignModel, isLeft: Bool) {
        let generator = UIImpactFeedbackGenerator(style: .light)
        generator.impactOccurred()
        
        withAnimation(.spring()) {
            if isLeft {
                if selectedLeft?.id == sign.id { selectedLeft = nil } else { selectedLeft = sign }
            } else {
                if selectedRight?.id == sign.id { selectedRight = nil } else { selectedRight = sign }
            }
            checkForMatch()
        }
    }
    
    func checkForMatch() {
        guard let left = selectedLeft, let right = selectedRight else { return }
        
        if left.text == right.text {
            let generator = UINotificationFeedbackGenerator()
            generator.notificationOccurred(.success)
            matchedPairs.insert(left.id)
            selectedLeft = nil
            selectedRight = nil
            onAddScore()
            
            if matchedPairs.count == leftItems.count {
                // Retrasar un poco la celebración para ver el último match
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                    withAnimation {
                        showSuccessOverlay = true
                    }
                }
            }
        } else {
            let generator = UINotificationFeedbackGenerator()
            generator.notificationOccurred(.error)
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                withAnimation {
                    selectedLeft = nil
                    selectedRight = nil
                }
            }
        }
    }
    
    enum CardState { case idle, selected, matched, error }
    
    func getCardState(_ sign: SignModel, isLeft: Bool) -> CardState {
        if matchedPairs.contains(sign.id) { return .matched }
        if isLeft && selectedLeft?.id == sign.id {
            if selectedRight != nil && selectedLeft!.text != selectedRight!.text { return .error }
            return .selected
        }
        if !isLeft && selectedRight?.id == sign.id {
            if selectedLeft != nil && selectedLeft!.text != selectedRight!.text { return .error }
            return .selected
        }
        return .idle
    }
}

struct MatchCard: View {
    enum ContentType { case text(String); case image(String) }
    let content: ContentType
    let state: MatchGameView.CardState
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 25)
                .fill(backgroundColor)
                .shadow(color: shadowColor, radius: state == .selected ? 3 : 6, x: 0, y: state == .selected ? 3 : 6)
            RoundedRectangle(cornerRadius: 25)
                .stroke(borderColor, lineWidth: borderWidth)
            switch content {
            case .text(let text):
                Text(text)
                    .font(.system(size: 60, weight: .black, design: .rounded))
                    .foregroundColor(textColor)
                    .minimumScaleFactor(0.5)
                    .padding()
            case .image(let imageName):
                Image(imageName)
                    .resizable()
                    .scaledToFit()
                    .padding(15)
            }
        }
        .frame(height: 160)
        .frame(maxWidth: .infinity)
        .scaleEffect(state == .selected ? 1.05 : 1.0)
    }
    
    var backgroundColor: Color {
        switch state {
        case .matched: return Color.green.opacity(0.2)
        case .error: return Color.red.opacity(0.1)
        case .selected: return Color.yellow.opacity(0.2)
        case .idle: return Color.white
        }
    }
    
    var borderColor: Color {
        switch state {
        case .matched: return Color.green
        case .error: return Color.red
        case .selected: return Color.yellow
        case .idle: return Color.white
        }
    }
    
    var borderWidth: CGFloat { return state == .idle ? 0 : 5 }
    
    var textColor: Color {
        switch state {
        case .matched: return .green
        case .error: return .red
        default: return .black
        }
    }
    
    var shadowColor: Color { return Color.black.opacity(0.1) }
}
