//
//  PalabrasYFrasesView.swift
//  Mimico
//
//  Created by Jorge Quiroga on 17/10/25.
//

import SwiftUI

/// Vista de juego especializada en el nivel "Palabras y Frases Comunes".
/// Simplemente envuelve ContentView para forzar el inicio en este nivel.
struct PalabrasYFrasesView: View {
    var body: some View {
        // Usa el ContentView principal, fijando el nivel a .commonWords.
        // Esto activa el "modo de nivel único" en ContentView.
        ContentView(initialLevel: .commonWords)
    }
}
