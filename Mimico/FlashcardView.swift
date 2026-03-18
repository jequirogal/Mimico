import SwiftUI

struct FlashcardView: View {
    let level: Level
    let signs: [SignModel]
    @State private var currentIndex: Int = 0
    let accentColor: Color
    
    init(level: Level) {
        self.level = level
        let filteredSigns = SignModel.allSigns.filter { $0.level == level }
        
        switch level {
        case .basicLetters: self.accentColor = Color(red: 0.25, green: 0.77, blue: 0.72)
        case .numbers: self.accentColor = Color(red: 0.94, green: 0.35, blue: 0.58)
        case .commonWords: self.accentColor = Color(red: 0.99, green: 0.76, blue: 0.29)
        case .stories: self.accentColor = Color(red: 0.9, green: 0.3, blue: 0.7)
        }
        
        if level == .numbers {
            self.signs = filteredSigns.sorted { (Int($0.text) ?? 0) < (Int($1.text) ?? 0) }
        } else {
            self.signs = filteredSigns.sorted { $0.text < $1.text }
        }
    }
    
    var body: some View {
        ZStack {
            // NUEVO FONDO
            PlayfulBackgroundView()
            
            VStack(spacing: 30) {
                Spacer()
                
                if !signs.isEmpty {
                    let sign = signs[currentIndex]
                    VStack(spacing: 20) {
                        Image(sign.imageName)
                            .resizable()
                            .scaledToFit()
                            .frame(maxWidth: .infinity, maxHeight: 450)
                            .background(Color.white)
                            .cornerRadius(30)
                            .shadow(color: .black.opacity(0.15), radius: 10, x: 0, y: 5)
                            .padding(.horizontal, 20)
                        
                        Text(sign.text)
                            .font(.system(size: 80, weight: .heavy, design: .rounded))
                            .foregroundColor(accentColor)
                            .padding(10)
                            .background(Color.white.opacity(0.8))
                            .cornerRadius(15)
                    }
                } else {
                    Text("No hay señas disponibles.")
                        .font(.largeTitle)
                        .foregroundColor(.gray)
                }
                
                Spacer()
                
                // Controles de Navegación
                if !signs.isEmpty {
                    VStack(spacing: 20) {
                        Text("\(currentIndex + 1) / \(signs.count)")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(.gray)
                        
                        HStack(spacing: 20) {
                            Button {
                                withAnimation { if currentIndex > 0 { currentIndex -= 1 } }
                            } label: {
                                Label("Anterior", systemImage: "arrow.left")
                                    .font(.system(size: 24, weight: .bold))
                                    .padding(.vertical, 20)
                                    .frame(maxWidth: .infinity)
                            }
                            .buttonStyle(.borderedProminent)
                            .tint(accentColor.opacity(0.8))
                            .cornerRadius(20)
                            .disabled(currentIndex == 0)
                            
                            Button {
                                withAnimation { if currentIndex < signs.count - 1 { currentIndex += 1 } }
                            } label: {
                                Label("Siguiente", systemImage: "arrow.right")
                                    .font(.system(size: 24, weight: .bold))
                                    .padding(.vertical, 20)
                                    .frame(maxWidth: .infinity)
                            }
                            .buttonStyle(.borderedProminent)
                            .tint(accentColor)
                            .cornerRadius(20)
                            .disabled(currentIndex == signs.count - 1)
                        }
                    }
                    .padding(.horizontal, 30)
                    .padding(.bottom, 30)
                }
            }
        }
        .navigationTitle("Aprender: \(level.rawValue)")
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                MimicoBackButton()
            }
        }
    }
}
