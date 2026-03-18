//
//  AbecedarioView.swift
//  Mimico
//
//  Created by Jorge Quiroga on 17/10/25.
//

import SwiftUI

/// Vista de juego especializada en el nivel "Abecedario".
/// Simplemente envuelve ContentView para forzar el inicio en este nivel.
struct AbecedarioView: View {
    var body: some View {
        // Usa el ContentView principal, fijando el nivel a .basicLetters (Abecedario).
        // Esto activa el "modo de nivel único" en ContentView.
        ContentView(initialLevel: .basicLetters)
    }
}

// MARK: - Preview
struct AbecedarioView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            GameOptionsView()
        }
        .navigationViewStyle(.stack)
    }
}
