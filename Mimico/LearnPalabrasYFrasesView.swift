import SwiftUI

// MARK: - LearnPalabrasYFrasesView (Modo Flashcard)

/// Esta vista ahora usa el nuevo FlashcardView para mostrar Palabras y Frases
/// de forma secuencial.
struct LearnPalabrasYFrasesView: View {
    
    var body: some View {
        // Llama a la nueva vista de Flashcard, pasándole el nivel de Palabras y Frases
        FlashcardView(level: .commonWords)
    }
}

// NOTA: Las estructuras ExpandableeSignCard y ExpandedSignView
// que estaban aquí han sido eliminadas porque ya no se usan en esta vista.
// Si son necesarias en OTRO archivo, asegúrate de moverlas.

#Preview {
    NavigationView {
        LearnPalabrasYFrasesView()
    }
}
