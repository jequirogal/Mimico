import SwiftUI

// MARK: - LearnAbecedarioView (Modo Flashcard)

/// Esta vista ahora usa el nuevo FlashcardView para mostrar el Abecedario
/// de forma secuencial.
struct LearnAbecedarioView: View {
    
    var body: some View {
        // Llama a la nueva vista de Flashcard, pasándole el nivel de Abecedario
        FlashcardView(level: .basicLetters)
    }
}

// NOTA: Las estructuras ExxpandableSignCard y ExpandeddSignView
// que estaban aquí han sido eliminadas porque ya no se usan en esta vista.
// Si son necesarias en OTRO archivo, asegúrate de moverlas a un
// archivo de componentes compartidos.

#Preview {
    
        LearnAbecedarioView()
    
}
