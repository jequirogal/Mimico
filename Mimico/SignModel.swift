import Foundation

// MARK: - Level Enum

enum Level: String, CaseIterable, Identifiable {
    case basicLetters = "Abecedario"
    case numbers = "Números"
    case commonWords = "Palabras y Frases"
    case stories = "Cuentos"
    
    var id: String { self.rawValue }
}

// MARK: - Game Enums (ACTUALIZADO)

/// Define los diferentes tipos de ejercicios.
enum ExerciseType {
    case textEntry          // Escribir la respuesta
    case multipleChoice     // Pregunta: Texto -> Opciones: Imágenes
    case matching           // Unir parejas
    case reverseChoice      // NUEVO: Pregunta: Imagen -> Opciones: Texto
}

// MARK: - SignModel

struct SignModel: Identifiable, Hashable {
    let id = UUID()
    let text: String
    let imageName: String
    let level: Level
    
    static let placeholderSign = SignModel(
        text: "Inicio",
        imageName: "logo_mimico",
        level: .basicLetters
    )
}

// MARK: - Sample Data

extension SignModel {
    /// Lista de todas las señas en la aplicación.
    static let allSigns: [SignModel] = [
        // Nivel 1: Abecedario (Letras)
        SignModel(text: "A", imageName: "sign_a", level: .basicLetters),
        SignModel(text: "B", imageName: "sign_b", level: .basicLetters),
        SignModel(text: "C", imageName: "sign_c", level: .basicLetters),
        SignModel(text: "D", imageName: "sign_d", level: .basicLetters),
        SignModel(text: "E", imageName: "sign_e", level: .basicLetters),
        SignModel(text: "F", imageName: "sign_f", level: .basicLetters),
        SignModel(text: "G", imageName: "sign_g", level: .basicLetters),
        SignModel(text: "H", imageName: "sign_h", level: .basicLetters),
        SignModel(text: "I", imageName: "sign_i", level: .basicLetters),
        SignModel(text: "J", imageName: "sign_j", level: .basicLetters),
        SignModel(text: "K", imageName: "sign_k", level: .basicLetters),
        SignModel(text: "L", imageName: "sign_l", level: .basicLetters),
        SignModel(text: "M", imageName: "sign_m", level: .basicLetters),
        SignModel(text: "N", imageName: "sign_n", level: .basicLetters),
        SignModel(text: "Ñ", imageName: "sign_ñe", level: .basicLetters),
        SignModel(text: "O", imageName: "sign_o", level: .basicLetters),
        SignModel(text: "P", imageName: "sign_p", level: .basicLetters),
        SignModel(text: "Q", imageName: "sign_q", level: .basicLetters),
        SignModel(text: "R", imageName: "sign_r", level: .basicLetters),
        SignModel(text: "S", imageName: "sign_s", level: .basicLetters),
        SignModel(text: "T", imageName: "sign_t", level: .basicLetters),
        SignModel(text: "U", imageName: "sign_u", level: .basicLetters),
        SignModel(text: "V", imageName: "sign_v", level: .basicLetters),
        SignModel(text: "W", imageName: "sign_w", level: .basicLetters),
        SignModel(text: "X", imageName: "sign_x", level: .basicLetters),
        SignModel(text: "Y", imageName: "sign_y", level: .basicLetters),
        SignModel(text: "Z", imageName: "sign_z", level: .basicLetters),

        // Nivel 2: Números
        SignModel(text: "0", imageName: "sign_num0", level: .numbers),
        SignModel(text: "1", imageName: "sign_num1", level: .numbers),
        SignModel(text: "2", imageName: "sign_num2", level: .numbers),
        SignModel(text: "3", imageName: "sign_num3", level: .numbers),
        SignModel(text: "4", imageName: "sign_num4", level: .numbers),
        SignModel(text: "5", imageName: "sign_num5", level: .numbers),
        SignModel(text: "6", imageName: "sign_num6", level: .numbers),
        SignModel(text: "7", imageName: "sign_num7", level: .numbers),
        SignModel(text: "8", imageName: "sign_num8", level: .numbers),
        SignModel(text: "9", imageName: "sign_num9", level: .numbers),
        SignModel(text: "10", imageName: "sign_num10", level: .numbers),
        
        // Nivel 3: Palabras y Frases Comunes
        SignModel(text: "Hola", imageName: "sign_hello", level: .commonWords),
        SignModel(text: "Gracias", imageName: "sign_gracias", level: .commonWords),
        SignModel(text: "Perdón", imageName: "sign_perdon", level: .commonWords),
        SignModel(text: "Perro", imageName: "sign_perro", level: .commonWords),
        SignModel(text: "Gato", imageName: "sign_gato", level: .commonWords),
        SignModel(text: "No", imageName: "sign_no", level: .commonWords),
        SignModel(text: "Sí", imageName: "sign_si", level: .commonWords),
        SignModel(text: "Por favor", imageName: "sign_por_favor", level: .commonWords),
        SignModel(text: "Ya", imageName: "sign_ya", level: .commonWords),
        
        // Palabras de Pregunta y Conectores
        SignModel(text: "¿Cómo te llamas?", imageName: "sign_como_te_llamas", level: .commonWords),
        SignModel(text: "¿Cómo?", imageName: "sign_como", level: .commonWords),
        SignModel(text: "Con", imageName: "sign_con", level: .commonWords),
        SignModel(text: "¿Cuál?", imageName: "sign_cual", level: .commonWords),
        SignModel(text: "¿Cuántos?", imageName: "sign_cuantos", level: .commonWords),
        SignModel(text: "¿Dónde?", imageName: "sign_donde", level: .commonWords),
        SignModel(text: "Yo", imageName: "sign_yo", level: .commonWords),
        SignModel(text: "Para", imageName: "sign_para", level: .commonWords),
        SignModel(text: "¿Qué?", imageName: "sign_que", level: .commonWords),
        SignModel(text: "¿Quién?", imageName: "sign_quien", level: .commonWords),
    ]
}
