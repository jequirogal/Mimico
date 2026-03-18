import SwiftUI

// MARK: - LearnNumerosView (Modo Flashcard)

/// Esta vista ahora usa el nuevo FlashcardView para mostrar los Números
/// de forma secuencial.
struct LearnNumerosView: View {
    
    var body: some View {
        // Llama a la nueva vista de Flashcard, pasándole el nivel de Números
        FlashcardView(level: .numbers)
    }
}

// NOTA: Las estructuras ExpandableSignCard y ExpandedSignView
// que estaban aquí han sido eliminadas porque ya no se usan en esta vista.
// Si son necesarias en OTRO archivo, asegúrate de moverlas.

#Preview {
    NavigationView {
        LearnNumerosView()
    }
}
