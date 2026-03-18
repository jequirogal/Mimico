import SwiftUI

// MARK: - Modelo de Fábula
struct FableModel: Identifiable {
    let id = UUID()
    let title: String
    let content: String
    let moral: String
    let iconName: String
    let color: Color
}

// MARK: - LearnCuentosView (Fábulas con Pop-up)

struct LearnCuentosView: View {
    
    // Estado para controlar qué fábula se está leyendo en grande
    @State private var selectedFable: FableModel? = nil
    
    // Lista de Fábulas (Total: 10)
    let fables: [FableModel] = [
        // 1. La Liebre y la Tortuga
        FableModel(
            title: "La Liebre y la Tortuga",
            content: "La liebre se burlaba de la tortuga por ser lenta. Decidieron hacer una carrera. La liebre, confiada de su velocidad, se echó a dormir una siesta a mitad del camino.\n\nLa tortuga, paso a paso y sin detenerse, siguió caminando con perseverancia. Cuando la liebre despertó, corrió lo más rápido que pudo, pero ya era tarde: la tortuga había cruzado la meta.",
            moral: "Lento pero seguro, se gana la carrera.",
            iconName: "hare.fill",
            color: Color(red: 0.25, green: 0.77, blue: 0.72) // Turquesa
        ),
        // 2. El León y el Ratón
        FableModel(
            title: "El León y el Ratón",
            content: "Un león atrapó a un pequeño ratón, pero lo dejó ir porque le dio pena. El ratoncito prometió devolverle el favor algún día. El león se rio, pensando que un animal tan pequeño no podría ayudarlo.\n\nTiempo después, el león quedó atrapado en una red de cazadores. El ratoncito escuchó sus rugidos, corrió hacia él y royó la red con sus dientes hasta liberar al gran león.",
            moral: "Los pequeños amigos pueden ser grandes aliados.",
            iconName: "pawprint.fill",
            color: Color(red: 0.99, green: 0.76, blue: 0.29) // Amarillo
        ),
        // 3. La Hormiga y la Cigarra
        FableModel(
            title: "La Hormiga y la Cigarra",
            content: "Durante el verano, la hormiga trabajaba sin parar guardando comida para el invierno, mientras la cigarra solo cantaba y descansaba bajo el sol.\n\nCuando llegó el invierno y el frío, la cigarra no tenía qué comer y buscó refugio. La hormiga, segura en su casita, tenía alimento de sobra gracias a su esfuerzo.",
            moral: "Hay un tiempo para trabajar y otro para divertirse.",
            iconName: "ant.fill",
            color: Color(red: 0.94, green: 0.35, blue: 0.58) // Rosa
        ),
        // 4. La Zorra y las Uvas
        FableModel(
            title: "La Zorra y las Uvas",
            content: "Una zorra hambrienta vio unos racimos de uvas maduras y deliciosas colgando de una parra alta. Saltó una y otra vez intentando alcanzarlas, pero estaban demasiado altas.\n\nCansada y sin éxito, la zorra se alejó diciendo: '¡Bah! Seguro que esas uvas están verdes y ácidas'.",
            moral: "No desprecies las cosas solo porque no puedes tenerlas.",
            iconName: "leaf.fill",
            color: Color.green // Verde
        ),
        // 5. El Viento y el Sol
        FableModel(
            title: "El Viento y el Sol",
            content: "El Viento y el Sol discutían sobre quién era más fuerte. Decidieron probarlo quitándole la capa a un viajero. El Viento sopló con furia, pero el hombre se aferró más a su capa.\n\nLuego salió el Sol, brillando suavemente. El hombre sintió calor y, poco a poco, se quitó la capa él mismo.",
            moral: "La suavidad y la persuasión son más poderosas que la fuerza bruta.",
            iconName: "sun.max.fill",
            color: Color.orange // Naranja
        ),
        // 6. La Paloma y la Hormiga
        FableModel(
            title: "La Paloma y la Hormiga",
            content: "Una hormiga cayó al río y se estaba ahogando. Una paloma la vio y le lanzó una hoja para que se salvara. La hormiga subió a la hoja y llegó a la orilla.\n\nPoco después, un cazador apuntaba a la paloma. La hormiga, agradecida, le picó el pie al cazador, haciéndolo fallar el tiro y salvando a su amiga.",
            moral: "El bien que haces siempre regresa a ti.",
            iconName: "bird.fill", // Usamos bird porque dove no es standard en todas las versiones
            color: Color.blue // Azul
        ),
        // 7. El Perro y su Reflejo
        FableModel(
            title: "El Perro y su Reflejo",
            content: "Un perro cruzaba un río llevando un gran hueso en su boca. Al mirar el agua, vio su propio reflejo y pensó que era otro perro con un hueso más grande.\n\nQuiso quitarle el hueso al 'otro perro' y, al abrir la boca para ladrar, su propio hueso cayó al río y se lo llevó la corriente.",
            moral: "Quien mucho abarca, poco aprieta. Valora lo que tienes.",
            iconName: "drop.fill", // Representando el agua/río
            color: Color.teal // Cian
        ),
        // 8. La Gallina de los Huevos de Oro
        FableModel(
            title: "La Gallina de los Huevos de Oro",
            content: "Un granjero tenía una gallina mágica que ponía un huevo de oro cada día. Se hizo rico poco a poco, pero su avaricia creció.\n\nPensando que la gallina tenía una mina de oro en su barriga, la abrió para sacarlo todo de una vez. Pero adentro era igual que cualquier otra gallina, y se quedó sin nada.",
            moral: "La avaricia rompe el saco.",
            iconName: "star.circle.fill", // Representando el oro
            color: Color.yellow // Dorado/Amarillo
        ),
        // 9. El Ratón de Campo y el de Ciudad
        FableModel(
            title: "El Ratón de Campo y de Ciudad",
            content: "Un ratón de ciudad visitó a su primo en el campo. Comieron trigo y raíces. El de ciudad lo invitó a su casa llena de lujos y pasteles.\n\nSin embargo, cada vez que iban a comer, aparecía un gato o un humano y tenían que huir asustados. El ratón de campo decidió volver a su hogar.",
            moral: "Es mejor una vida humilde y tranquila que una lujosa con miedo.",
            iconName: "house.fill",
            color: Color.brown // Marrón
        ),
        // 10. El Cuervo y la Jarra
        FableModel(
            title: "El Cuervo y la Jarra",
            content: "Un cuervo sediento encontró una jarra con un poco de agua en el fondo. Su pico no alcanzaba para beber.\n\nEn lugar de rendirse, el cuervo recogió piedritas y las fue tirando dentro de la jarra una por una. El nivel del agua subió lentamente hasta que pudo beber y salvar su vida.",
            moral: "El ingenio y la paciencia resuelven grandes problemas.",
            iconName: "lightbulb.circle.fill", // Representando ingenio
            color: Color.purple // Morado
        )
    ]
    
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                // Fondo Animado
                PlayfulBackgroundView()
                
                // Lista Principal (ScrollView)
                ScrollView {
                    VStack(spacing: 30) {
                        
                        // Encabezado
                        VStack(spacing: 10) {
                            Text("CUENTOS MÁGICOS")
                                .font(.system(size: 40, weight: .heavy, design: .rounded))
                                .foregroundColor(Color(red: 0.31, green: 0.35, blue: 0.53))
                                .multilineTextAlignment(.center)
                                .shadow(color: .white, radius: 2)
                            
                            Text("Toca un cuento para leerlo")
                                .font(.title3)
                                .fontWeight(.medium)
                                .foregroundColor(.gray)
                        }
                        .padding(.top, 30)
                        
                        // Tarjetas de Fábulas (Botones)
                        ForEach(fables) { fable in
                            Button(action: {
                                withAnimation(.spring()) {
                                    selectedFable = fable
                                }
                            }) {
                                FableCard(fable: fable)
                            }
                            .buttonStyle(ScaleButtonStyle()) // Efecto de pulsación
                            .frame(maxWidth: 650)
                            .padding(.horizontal, 20)
                        }
                        
                        Spacer().frame(height: 50)
                    }
                    .frame(maxWidth: .infinity)
                }
                .blur(radius: selectedFable != nil ? 5 : 0) // Desenfoca el fondo cuando hay un cuento abierto
                
                // --- VISTA EMERGENTE (POP-UP) ---
                if let fable = selectedFable {
                    Color.black.opacity(0.4)
                        .ignoresSafeArea()
                        .onTapGesture {
                            withAnimation { selectedFable = nil }
                        }
                        .transition(.opacity)
                    
                    FableDetailView(fable: fable) {
                        withAnimation { selectedFable = nil }
                    }
                    .padding(20)
                    .frame(maxWidth: 700, maxHeight: 800)
                    .transition(.scale(scale: 0.8).combined(with: .opacity))
                    .zIndex(100)
                }
            }
        }
        .navigationTitle("Cuentos")
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                MimicoBackButton()
            }
        }
    }
}

// MARK: - Vista Detallada (El Pop-up Grande Corregido)

struct FableDetailView: View {
    let fable: FableModel
    let onClose: () -> Void
    
    var body: some View {
        // Usamos ZStack con alignment top para que el icono pueda "flotar" sobre la tarjeta
        ZStack(alignment: .topTrailing) {
            
            // 1. TARJETA BLANCA (CONTENIDO)
            // La desplazamos hacia abajo (padding top) para dejar espacio al icono flotante
            VStack(spacing: 0) {
                ScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                        
                        // Espacio extra arriba para que el título no choque con el icono
                        Text(fable.title)
                            .font(.system(size: 32, weight: .heavy, design: .rounded))
                            .foregroundColor(fable.color)
                            .padding(.top, 40) // Bajamos el título para dar espacio visual
                        
                        // Contenido (Texto Grande)
                        Text(fable.content)
                            .font(.system(size: 24, design: .rounded))
                            .foregroundColor(.black.opacity(0.8))
                            .lineSpacing(8)
                        
                        Divider()
                            .padding(.vertical, 10)
                        
                        // Moraleja Destacada
                        HStack(alignment: .top, spacing: 15) {
                            Image(systemName: "lightbulb.fill")
                                .font(.largeTitle)
                                .foregroundColor(.yellow)
                                .shadow(color: .orange, radius: 0, x: 1, y: 1)
                            
                            VStack(alignment: .leading, spacing: 5) {
                                Text("MORALEJA")
                                    .font(.headline)
                                    .fontWeight(.black)
                                    .foregroundColor(.gray)
                                    .tracking(2)
                                
                                Text(fable.moral)
                                    .font(.system(size: 22, weight: .bold, design: .rounded))
                                    .foregroundColor(fable.color)
                                    .italic()
                            }
                        }
                        .padding()
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(fable.color.opacity(0.15))
                        .cornerRadius(20)
                    }
                    .padding(30)
                }
            }
            .background(Color.white)
            .cornerRadius(40)
            .shadow(color: .black.opacity(0.2), radius: 20, x: 0, y: 10)
            .padding(.top, 40) // IMPORTANTE: Empuja la tarjeta blanca hacia abajo
            
            // 2. ICONO FLOTANTE (ARRIBA IZQUIERDA)
            // Está "fuera" de la tarjeta blanca para que no se corte
            HStack {
                Image(systemName: fable.iconName)
                    .resizable()       // Permite redimensionar
                    .scaledToFit()     // Mantiene la proporción
                    .frame(width: 45, height: 45) // Tamaño fijo seguro
                    .foregroundColor(.white)
                    .padding(25)       // Relleno dentro del círculo
                    .background(
                        Circle()
                            .fill(fable.color)
                            .shadow(radius: 5)
                    )
                Spacer()
            }
            .padding(.leading, 40) // Alineación horizontal con respecto a la tarjeta
            
            // 3. BOTÓN CERRAR (ARRIBA DERECHA)
            Button(action: onClose) {
                Image(systemName: "xmark.circle.fill")
                    .font(.system(size: 50))
                    .foregroundColor(.red)
                    .background(Circle().fill(Color.white))
                    .shadow(radius: 5)
            }
            .offset(x: 10, y: 25) // Posición ajustada a la esquina de la tarjeta desplazada
        }
    }
}

// MARK: - Tarjeta Resumen (Para la lista)

struct FableCard: View {
    let fable: FableModel
    
    var body: some View {
        HStack(spacing: 20) {
            ZStack {
                Circle()
                    .fill(fable.color.opacity(0.2))
                    .frame(width: 70, height: 70)
                
                // CORRECCIÓN: Usar resizable y frame en lugar de font para evitar cortes
                Image(systemName: fable.iconName)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 35, height: 35)
                    .foregroundColor(fable.color)
            }
            
            VStack(alignment: .leading, spacing: 5) {
                Text(fable.title)
                    .font(.system(size: 22, weight: .bold, design: .rounded))
                    .foregroundColor(Color(red: 0.31, green: 0.35, blue: 0.53))
                    .multilineTextAlignment(.leading)
                
                Text("Toca para leer...")
                    .font(.subheadline)
                    .foregroundColor(.gray)
                    .italic()
            }
            
            Spacer()
            
            Image(systemName: "chevron.right.circle.fill")
                .font(.title)
                .foregroundColor(fable.color.opacity(0.5))
        }
        .padding(20)
        .background(Color.white)
        .cornerRadius(25)
        .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 3)
    }
}

// Estilo de botón para que se sienta táctil
struct ScaleButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.95 : 1)
            .animation(.easeOut(duration: 0.2), value: configuration.isPressed)
    }
}

// MARK: - Preview
struct LearnCuentosView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            LearnCuentosView()
        }
    }
}
