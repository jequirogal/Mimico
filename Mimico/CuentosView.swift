//
//  CuentosView.swift
//  Mimico
//
//  Created by Coding Partner
//

import SwiftUI

/// Vista de juego especializada en el nivel "Cuentos".
/// Simplemente envuelve ContentView para forzar el inicio en este nuevo nivel.
struct CuentosView: View {
    var body: some View {
        // Usa el ContentView principal, fijando el nivel a .stories.
        // Esto activa el "modo de nivel único" en ContentView.
        ContentView(initialLevel: .stories)
    }
}


