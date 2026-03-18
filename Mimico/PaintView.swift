import SwiftUI

// MARK: - 1. Modelos de Datos (Sin cambios)
struct PixelModel: Identifiable, Equatable {
    let id = UUID()
    var color: Color = .white
    let targetColor: Color
    let number: Int
}

struct DrawingPattern {
    let name: String
    let grid: [[Int]]
}

let colorPalette: [Int: Color] = [
    0: .clear,
    1: Color(red: 0.2, green: 0.2, blue: 0.2),
    2: Color(red: 0.8, green: 0.0, blue: 0.0),
    3: Color(red: 1.0, green: 0.6, blue: 0.0),
    4: Color(red: 1.0, green: 0.85, blue: 0.0),
    5: Color(red: 0.3, green: 0.8, blue: 0.3),
    6: Color(red: 0.2, green: 0.6, blue: 0.9),
    7: Color(red: 0.6, green: 0.4, blue: 0.8),
    8: Color(red: 1.0, green: 0.7, blue: 0.8),
    9: Color(red: 0.6, green: 0.4, blue: 0.2)
]

let pixelArtDrawings: [DrawingPattern] = [
    DrawingPattern(
        name: "Patito de Hule 🦆",
        grid: [
            [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
            [0,0,0,0,0,4,4,4,4,4,0,0,0,0,0,0],
            [0,0,0,0,4,4,4,4,4,4,4,0,0,0,0,0],
            [0,0,0,4,1,4,4,4,4,4,4,4,0,0,0,0],
            [0,0,0,4,4,4,4,4,4,4,4,4,0,0,0,0],
            [0,0,3,3,3,4,4,4,4,4,4,0,0,0,0,0],
            [0,0,3,3,3,4,4,4,4,4,0,0,0,0,0,0],
            [0,0,0,4,4,4,4,4,4,4,0,0,0,0,0,0],
            [0,4,4,4,4,4,4,4,4,4,4,4,4,0,0,0],
            [4,4,4,4,4,4,4,7,7,4,4,4,4,4,0,0],
            [4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,0],
            [4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,0],
            [0,4,4,4,4,4,4,4,4,4,4,4,4,4,0,0],
            [0,0,6,6,6,6,6,6,6,6,6,6,6,0,0,0],
            [0,6,6,6,6,6,6,6,6,6,6,6,6,6,0,0],
            [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0]
        ]
    ),
    DrawingPattern(
        name: "Flor Feliz 🌻",
        grid: [
            [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
            [0,0,0,0,4,4,0,0,0,4,4,0,0,0,0,0],
            [0,0,0,4,4,4,4,0,4,4,4,4,0,0,0,0],
            [0,0,0,4,4,2,2,2,2,2,4,4,0,0,0,0],
            [0,0,0,0,2,2,2,2,2,2,2,0,0,0,0,0],
            [0,0,0,0,2,2,1,2,1,2,2,0,0,0,0,0],
            [0,0,0,4,2,2,2,2,2,2,2,4,0,0,0,0],
            [0,0,0,4,4,2,2,3,2,2,4,4,0,0,0,0],
            [0,0,0,0,4,4,0,5,0,4,4,0,0,0,0,0],
            [0,0,0,0,0,0,0,5,0,0,0,0,0,0,0,0],
            [0,0,5,5,0,0,0,5,0,0,0,5,5,0,0],
            [0,0,5,5,5,0,0,5,0,0,5,5,5,0,0],
            [0,0,0,5,5,5,0,5,0,5,5,5,0,0,0],
            [0,0,0,0,5,5,0,5,0,5,5,0,0,0,0],
            [0,0,0,0,0,0,9,9,9,0,0,0,0,0,0,0],
            [0,0,0,0,0,9,9,9,9,9,0,0,0,0,0,0]
        ]
    ),
    DrawingPattern(
        name: "Cohete Espacial 🚀",
        grid: [
            [0,0,0,0,0,0,0,2,0,0,0,0,0,0,0,0],
            [0,0,0,0,0,0,2,2,2,0,0,0,0,0,0,0],
            [0,0,0,0,0,0,2,2,2,0,0,0,0,0,0,0],
            [0,0,0,0,0,0,4,4,4,0,0,0,0,0,0,0],
            [0,0,0,0,0,0,4,6,4,0,0,0,0,0,0,0],
            [0,0,0,0,0,0,4,6,4,0,0,0,0,0,0,0],
            [0,0,0,0,0,0,4,4,4,0,0,0,0,0,0,0],
            [0,0,0,0,0,0,4,4,4,0,0,0,0,0,0,0],
            [0,0,0,0,0,2,4,4,4,2,0,0,0,0,0,0],
            [0,0,0,0,2,2,4,4,4,2,2,0,0,0,0,0],
            [0,0,0,2,2,2,4,4,4,2,2,2,0,0,0,0],
            [0,0,0,2,2,2,0,3,0,2,2,2,0,0,0,0],
            [0,0,0,0,0,0,3,3,3,0,0,0,0,0,0,0],
            [0,0,0,0,0,3,3,4,3,3,0,0,0,0,0,0],
            [0,0,0,0,0,0,4,0,4,0,0,0,0,0,0,0],
            [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0]
        ]
    )
]

func createInitialPixels(for pattern: DrawingPattern) -> [PixelModel] {
    var tempPixels: [PixelModel] = []
    for row in 0..<16 {
        for col in 0..<16 {
            var number = 0
            if row < pattern.grid.count && col < pattern.grid[row].count {
                number = pattern.grid[row][col]
            }
            let target = colorPalette[number] ?? .clear
            tempPixels.append(PixelModel(color: .white, targetColor: target, number: number))
        }
    }
    return tempPixels
}

// MARK: - 2. Vista Principal (PaintView)

struct PaintView: View {
    @State private var pixels: [PixelModel] = []
    @State private var selectedNumber: Int = 1
    @State private var currentDrawingIndex: Int = 0
    @State private var showSuccess: Bool = false
    @State private var canvasID = UUID()

    var currentPattern: DrawingPattern {
        if pixelArtDrawings.isEmpty { return DrawingPattern(name: "Error", grid: []) }
        return pixelArtDrawings[currentDrawingIndex % pixelArtDrawings.count]
    }
    
    let columnsConfig = Array(repeating: GridItem(.flexible(), spacing: 1), count: 16)

    var isDrawingComplete: Bool {
        return pixels.allSatisfy { $0.number == 0 || $0.color == $0.targetColor }
    }

    var body: some View {
        GeometryReader { geometry in
            ZStack {
                PlayfulBackgroundView()
                
                VStack(spacing: 0) {
                    
                    // ------------------------------------------------
                    // 1. ZONA SUPERIOR: HEADER
                    // ------------------------------------------------
                    HStack(alignment: .top, spacing: 20) {
                        
                        // [IZQUIERDA] TÍTULO
                        VStack(alignment: .leading, spacing: 5) {
                            Text("DIBUJANDO:")
                                .font(.caption)
                                .fontWeight(.bold)
                                .foregroundColor(.gray)
                                .tracking(1)
                            
                            Text(currentPattern.name)
                                .font(.system(size: 38, weight: .black, design: .rounded))
                                .foregroundColor(Color(red: 0.31, green: 0.35, blue: 0.53))
                                .lineLimit(2)
                                .minimumScaleFactor(0.6)
                        }
                        .padding(20)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .frame(height: 140)
                        .background(Color.white.opacity(0.85))
                        .cornerRadius(25)
                        .shadow(color: .black.opacity(0.05), radius: 5, x: 0, y: 3)
                        
                        // [DERECHA] COLORES
                        VStack(alignment: .leading, spacing: 8) {
                            Text("COLORES")
                                .font(.caption)
                                .fontWeight(.bold)
                                .foregroundColor(.gray)
                                .tracking(1)
                            
                            LazyVGrid(columns: [GridItem(.adaptive(minimum: 45))], spacing: 8) {
                                let usedNumbers = Array(Set(currentPattern.grid.flatMap { $0 })).filter { $0 != 0 }.sorted()
                                
                                ForEach(usedNumbers, id: \.self) { number in
                                    ColorButton(
                                        number: number,
                                        color: colorPalette[number] ?? .gray,
                                        isSelected: selectedNumber == number,
                                        action: { selectedNumber = number }
                                    )
                                }
                            }
                        }
                        .padding(15)
                        .frame(width: 190, height: 140)
                        .background(Color.white.opacity(0.85))
                        .cornerRadius(25)
                        .shadow(color: .black.opacity(0.05), radius: 5, x: 0, y: 3)
                    }
                    .padding(.top, 15)
                    .padding(.trailing, 25)
                    .padding(.leading, 80) // Espacio para el botón
                    .frame(height: 160)
                    
                    // ------------------------------------------------
                    // 2. ZONA CENTRAL: CANVAS
                    // ------------------------------------------------
                    GeometryReader { innerGeo in
                        ZStack {
                            let sideLength = min(innerGeo.size.width, innerGeo.size.height) - 10
                            
                            ZStack {
                                RoundedRectangle(cornerRadius: 30)
                                    .fill(Color.white)
                                    .shadow(color: .black.opacity(0.1), radius: 10, x: 0, y: 5)
                                
                                LazyVGrid(columns: columnsConfig, spacing: 1) {
                                    ForEach(pixels.indices, id: \.self) { index in
                                        PixelView(
                                            pixel: pixels[index],
                                            selectedNumber: selectedNumber
                                        ) {
                                            paintPixel(at: index)
                                        }
                                    }
                                }
                                .padding(12)
                                .id(canvasID)
                            }
                            .frame(width: sideLength, height: sideLength)
                            .position(x: innerGeo.size.width / 2, y: innerGeo.size.height / 2)
                            
                            if isDrawingComplete {
                                Text("¡Excelente!")
                                    .font(.system(size: 60, weight: .heavy, design: .rounded))
                                    .foregroundColor(.green)
                                    .shadow(color: .white, radius: 4)
                                    .transition(.scale)
                                    .zIndex(1)
                            }
                        }
                    }
                    .padding(.vertical, 10)
                    
                    // ------------------------------------------------
                    // 3. ZONA INFERIOR: BOTONES
                    // ------------------------------------------------
                    HStack(spacing: 30) {
                        Button(action: {
                            withAnimation { loadPattern(currentDrawingIndex) }
                        }) {
                            HStack {
                                Image(systemName: "trash.fill")
                                Text("Borrar")
                            }
                            .font(.title2.bold())
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity, maxHeight: 65)
                            .background(Color.orange)
                            .cornerRadius(25)
                            .shadow(color: .orange.opacity(0.4), radius: 5, x: 0, y: 4)
                        }
                        
                        Button(action: {
                            withAnimation {
                                currentDrawingIndex = (currentDrawingIndex + 1) % pixelArtDrawings.count
                                loadPattern(currentDrawingIndex)
                            }
                        }) {
                            HStack {
                                Text("Siguiente")
                                Image(systemName: "arrow.right.circle.fill")
                            }
                            .font(.title2.bold())
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity, maxHeight: 65)
                            .background(Color.blue)
                            .cornerRadius(25)
                            .shadow(color: .blue.opacity(0.4), radius: 5, x: 0, y: 4)
                        }
                    }
                    .padding(.horizontal, 40)
                    .frame(height: 100)
                    .padding(.bottom, 10)
                }
                
                // --- BOTÓN DE REGRESO FLOTANTE (CORREGIDO) ---
                VStack {
                    HStack {
                        MimicoBackButton()
                            .padding(.leading, 20)
                            // AQUI ESTÁ LA MAGIA:
                            // Sumamos la zona segura del dispositivo + 10 pts extra
                            .padding(.top, geometry.safeAreaInsets.top + 10)
                        Spacer()
                    }
                    Spacer()
                }
                // Aseguramos que el botón pueda recibir toques incluso si el fondo ignora safe area
                .ignoresSafeArea(.keyboard, edges: .bottom)
                
                // Celebración
                if showSuccess {
                    SuccessCelebrationView(message: "¡Artista!") {
                        showSuccess = false
                    }
                    .zIndex(100)
                }
            }
        }
        .onAppear { loadPattern(currentDrawingIndex) }
        .navigationBarBackButtonHidden(true)
    }

    func loadPattern(_ index: Int) {
        if pixelArtDrawings.isEmpty { return }
        let safeIndex = index % pixelArtDrawings.count
        self.pixels = createInitialPixels(for: pixelArtDrawings[safeIndex])
        self.canvasID = UUID()
        self.showSuccess = false
    }

    func paintPixel(at index: Int) {
        guard index < pixels.count else { return }
        let pixel = pixels[index]
        if pixel.number == 0 { return }
        
        if selectedNumber == pixel.number {
            let generator = UIImpactFeedbackGenerator(style: .light)
            generator.impactOccurred()
            pixels[index].color = pixel.targetColor
            
            if isDrawingComplete {
                let successGen = UINotificationFeedbackGenerator()
                successGen.notificationOccurred(.success)
                withAnimation { showSuccess = true }
            }
        } else {
            let generator = UINotificationFeedbackGenerator()
            generator.notificationOccurred(.error)
        }
    }
}

// Estructuras auxiliares (PixelView, ColorButton, etc.) se mantienen igual
struct PixelView: View {
    let pixel: PixelModel
    let selectedNumber: Int
    var onTap: () -> Void
    
    var body: some View {
        ZStack {
            Rectangle()
                .fill(pixel.color == .white ? Color(white: 0.96) : pixel.color)
                .cornerRadius(3)
            
            if pixel.color == .white && pixel.number != 0 {
                Text("\(pixel.number)")
                    .font(.system(size: 14, weight: .bold, design: .rounded))
                    .foregroundColor(.gray.opacity(0.5))
                    .minimumScaleFactor(0.5)
            }
        }
        .aspectRatio(1.0, contentMode: .fit)
        .onTapGesture(perform: onTap)
        .overlay(
            RoundedRectangle(cornerRadius: 2)
                .stroke(Color.yellow, lineWidth: (pixel.color == .white && pixel.number == selectedNumber) ? 3 : 0)
        )
    }
}

struct ColorButton: View {
    let number: Int
    let color: Color
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            ZStack {
                Circle()
                    .fill(color)
                    .frame(width: 50, height: 50)
                    .shadow(radius: 2)
                
                Text("\(number)")
                    .font(.headline)
                    .fontWeight(.heavy)
                    .foregroundColor(.white)
                    .shadow(color: .black.opacity(0.3), radius: 1, x: 1, y: 1)
                
                if isSelected {
                    Circle()
                        .stroke(Color.black.opacity(0.5), lineWidth: 3)
                        .frame(width: 55, height: 55)
                }
            }
        }
        .scaleEffect(isSelected ? 1.1 : 1.0)
        .animation(.spring(), value: isSelected)
    }
}
