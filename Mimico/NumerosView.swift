//
//  NumerosView.swift
//  Mimico
//
//  Created by Jorge Quiroga on 17/10/25.
//

import SwiftUI

/// Vista de juego especializada en el nivel "Números".
/// Simplemente envuelve ContentView para forzar el inicio en este nivel.
struct NumerosView: View {
    var body: some View {
        // Usa el ContentView principal, fijando el nivel a .numbers.
        // Esto activa el "modo de nivel único" en ContentView.
        ContentView(initialLevel: .numbers)
    }
}
