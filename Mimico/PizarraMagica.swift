import SwiftUI

struct DrawingStroke: Identifiable {
    var id = UUID()
    var points: [CGPoint] = []
    var color: Color = .black
    var lineWidth: CGFloat = 10
}

struct NamedColor: Identifiable {
    let id = UUID()
    let color: Color
    let name: String
}

struct DrawingView: View {
    @State private var strokes: [DrawingStroke] = []
    @State private var currentStroke: DrawingStroke = DrawingStroke()
    @State private var selectedColor: Color = .black

    let colorOptions: [NamedColor] = [
        NamedColor(color: .black, name: "Negro"),
        NamedColor(color: .blue, name: "Azul"),
        NamedColor(color: .red, name: "Rojo"),
        NamedColor(color: .green, name: "Verde"),
        NamedColor(color: .yellow, name: "Amarillo"),
        NamedColor(color: .purple, name: "Morado"),
        NamedColor(color: .orange, name: "Naranja"),
        NamedColor(color: .teal, name: "Cian")
    ]

    var drag: some Gesture {
        DragGesture(minimumDistance: 0)
            .onChanged { value in
                if currentStroke.points.isEmpty {
                    currentStroke = DrawingStroke(
                        points: [value.location],
                        color: selectedColor,
                        lineWidth: 10
                    )
                } else {
                    currentStroke.points.append(value.location)
                }
            }
            .onEnded { value in
                currentStroke.points.append(value.location)
                strokes.append(currentStroke)
                currentStroke = DrawingStroke()
            }
    }

    var selectedColorName: String {
        return colorOptions.first(where: { $0.color == selectedColor })?.name ?? "Color"
    }

    var body: some View {
        VStack(spacing: 0) {
            VStack(spacing: 8) {
                Text("🎨 Pizarra Mágica 🖍️")
                    .font(.largeTitle)
                    .fontWeight(.heavy)
                    .foregroundColor(.gray)

                HStack {
                    HStack(spacing: 5) {
                        Circle()
                            .fill(selectedColor)
                            .frame(width: 50, height: 50)
                            .shadow(radius: 3)

                        Text(selectedColorName)
                            .font(.headline)
                            .foregroundColor(.gray)
                    }
                    .padding(.leading)

                    Divider().frame(height: 30)

                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 15) {
                            ForEach(colorOptions) { namedColor in
                                Button {
                                    selectedColor = namedColor.color
                                } label: {
                                    Circle()
                                        .fill(namedColor.color)
                                        .frame(width: 50, height: 50)
                                        .overlay(
                                            Circle()
                                                .stroke(selectedColor == namedColor.color ? Color.gray.opacity(0.8) : Color.clear, lineWidth: 3)
                                                .shadow(radius: selectedColor == namedColor.color ? 3 : 0)
                                        )
                                }
                            }
                        }
                        .padding(.horizontal, 5)
                    }

                    Spacer()

                    Button(role: .destructive) {
                        strokes.removeAll()
                    } label: {
                        Label("Borrar", systemImage: "trash.fill")
                            .font(.headline)
                            .foregroundColor(.red)
                            .padding(.horizontal)
                    }
                }
            }
            .padding(.vertical, 10)
            .background(Color(white: 0.95))

            ZStack {
                Color(white: 0.98)
                Canvas { context, size in
                    for stroke in strokes {
                        var path = Path()
                        path.addLines(stroke.points)
                        context.stroke(path, with: .color(stroke.color), style: StrokeStyle(lineWidth: stroke.lineWidth, lineCap: .round, lineJoin: .round))
                    }
                    var currentPath = Path()
                    currentPath.addLines(currentStroke.points)
                    context.stroke(currentPath, with: .color(currentStroke.color), style: StrokeStyle(lineWidth: currentStroke.lineWidth, lineCap: .round, lineJoin: .round))
                }
                .gesture(drag)
            }
            .cornerRadius(10)
            .padding(10)
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(Color.red, lineWidth: 9)
                    .padding(20)
            )
            .ignoresSafeArea(.all, edges: .bottom)
        }
        // ⭐️ BOTÓN DE REGRESO ⭐️
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                MimicoBackButton()
            }
        }
    }
}


