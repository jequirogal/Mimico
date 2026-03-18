import SwiftUI
import AVKit
import CoreMedia

// MARK: - HomeView Responsive

struct HomeView: View {
    
    // Nombres de Assets y colores
    private let videoFilename = "Video_Mimico 2"
    
    // Colores para el degradado del título
    private let titleGradientColors: [Color] = [
        Color(red: 1.0, green: 0.7, blue: 0.0), // Naranja
        Color(red: 0.8, green: 0.0, blue: 0.0)  // Rojo
    ]
    
    // Colores para el degradado del botón
    private let buttonStartColor = Color(red: 1.0, green: 0.9, blue: 0.2)
    private let buttonEndColor = Color(red: 0.9, green: 0.3, blue: 0.7)
    
    private var videoURL: URL? {
        Bundle.main.url(forResource: videoFilename, withExtension: "mp4")
    }
    
    @State private var player: AVPlayer?
    
    var body: some View {
        NavigationView {
            // GeometryReader nos da el tamaño exacto de la pantalla actual
            GeometryReader { geometry in
                let width = geometry.size.width
                let height = geometry.size.height
                
                ZStack {
                    // 1. FONDO
                    Color.white.ignoresSafeArea(.all)
                    
                    // 2. CONTENIDO UI
                    VStack(spacing: 0) {
                        
                        // Spacer superior dinámico para centrar verticalmente
                        Spacer()
                        
                        // --- TÍTULOS ---
                        // He separado el título del subtítulo para evitar superposiciones raras
                        VStack(spacing: height * 0.01) {
                            Text("MIMICO")
                                .font(.custom("Chalkboard SE", size: width * 0.15)) // 15% del ancho de pantalla
                                .fontWeight(.heavy)
                                .foregroundStyle(
                                    LinearGradient(
                                        gradient: Gradient(colors: titleGradientColors),
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .shadow(color: .gray.opacity(0.4), radius: 4, x: 2, y: 2)
                            
                            Text("¡SEÑALA TU CAMINO!")
                                .font(.custom("Chalkboard SE", size: width * 0.06)) // 6% del ancho
                                .fontWeight(.bold)
                                .foregroundColor(.gray)
                        }
                        .padding(.bottom, height * 0.03) // Padding proporcional
                        
                        // --- 3. VIDEO CENTRAL ---
                        if let player = player {
                            LoopingVideoPlayer(player: player)
                                // Aquí está la magia: El video ocupará el 45% de la altura disponible
                                // y el ancho se ajustará para mantener la proporción (aspect ratio)
                                .frame(height: height * 0.45)
                                .frame(maxWidth: width * 0.8) // Que no pase del 80% del ancho
                                .cornerRadius(20)
                            
                                .disabled(true)
                                .allowsHitTesting(false)
                                .onAppear {
                                    player.isMuted = true
                                    player.play()
                                    NotificationCenter.default.addObserver(forName: .AVPlayerItemDidPlayToEndTime, object: player.currentItem, queue: .main) { _ in
                                        player.seek(to: CMTime.zero)
                                        player.play()
                                    }
                                }
                                .onDisappear {
                                    player.pause()
                                    NotificationCenter.default.removeObserver(self)
                                }
                        } else {
                            // Placeholder
                            Text("Cargando video...")
                                .frame(width: width * 0.5, height: height * 0.4)
                                .background(Color.gray.opacity(0.2))
                                .cornerRadius(15)
                        }
                        
                        Spacer().frame(height: height * 0.05) // Separación proporcional entre video y botón
                        
                        // --- 4. BOTÓN ---
                        NavigationLink(destination: ModeSelectionView()) {
                            Text("¡Empezar a Jugar!")
                                .font(.custom("Chalkboard SE", size: width * 0.05)) // Texto escala con pantalla
                                .fontWeight(.bold)
                                .padding(.vertical, height * 0.025)
                                .padding(.horizontal, width * 0.08)
                                .background(
                                    LinearGradient(gradient: Gradient(colors: [buttonStartColor, buttonEndColor]), startPoint: .leading, endPoint: .trailing)
                                )
                                .foregroundColor(.white)
                                .cornerRadius(50)
                                .shadow(color: Color.black.opacity(0.2), radius: 8, x: 0, y: 5)
                        }
                        
                        // Spacer inferior para empujar todo al centro
                        Spacer()
                    }
                    .frame(width: width, height: height)
                }
            }
            .navigationBarHidden(true)
            .onAppear {
                if let url = videoURL {
                    player = AVPlayer(url: url)
                }
            }
        }
        .navigationViewStyle(.stack)
    }
}

// Mantenemos tus componentes de video igual, funcionan bien
struct LoopingVideoPlayer: UIViewRepresentable {
    let player: AVPlayer
    func makeUIView(context: Context) -> UIView {
        let view = PlayerUIView(frame: .zero)
        view.playerLayer.player = player
        view.playerLayer.videoGravity = .resizeAspect // Importante para no deformar
        return view
    }
    func updateUIView(_ uiView: UIView, context: Context) {}
}

class PlayerUIView: UIView {
    override static var layerClass: AnyClass { return AVPlayerLayer.self }
    var playerLayer: AVPlayerLayer { return layer as! AVPlayerLayer }
}

#Preview {
    HomeView()
}
