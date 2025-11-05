//
//  SettingsView.swift
//  ParticlePlayground
//
//  Settings and controls panel
//

import SwiftUI

struct SettingsView: View {
    @ObservedObject var particleSystem: ParticleSystem
    @Binding var isPresented: Bool

    let colorSchemes: [(name: String, colors: [Color])] = [
        ("Ocean", [.blue, .cyan, .teal, Color(red: 0.4, green: 0.6, blue: 1.0)]),
        ("Fire", [.red, .orange, .yellow, Color(red: 1.0, green: 0.3, blue: 0.0)]),
        ("Forest", [.green, Color(red: 0.2, green: 0.8, blue: 0.2), Color(red: 0.0, green: 0.6, blue: 0.3), .mint]),
        ("Sunset", [.purple, .pink, .orange, Color(red: 1.0, green: 0.4, blue: 0.7)]),
        ("Neon", [.pink, .cyan, Color(red: 0.5, green: 1.0, blue: 0.0), Color(red: 1.0, green: 0.0, blue: 1.0)]),
        ("Arctic", [.white, .cyan, .blue, Color(red: 0.8, green: 0.9, blue: 1.0)]),
        ("Galaxy", [.purple, .blue, .pink, Color(red: 0.6, green: 0.2, blue: 1.0)])
    ]

    var body: some View {
        HStack {
            Spacer()

            VStack(alignment: .leading, spacing: 20) {
                // Header
                HStack {
                    Text("Settings")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(.white)

                    Spacer()

                    Button(action: {
                        isPresented = false
                    }) {
                        Image(systemName: "xmark.circle.fill")
                            .font(.title2)
                            .foregroundColor(.white.opacity(0.7))
                    }
                }
                .padding(.bottom, 10)

                Divider()
                    .background(Color.white.opacity(0.3))

                // Particle Modes
                Text("Particle Effects")
                    .font(.headline)
                    .foregroundColor(.white.opacity(0.9))

                VStack(spacing: 12) {
                    ModeButton(title: "⛲ Fountain", mode: .fountain, particleSystem: particleSystem)
                    ModeButton(title: "💥 Explosion", mode: .explosion, particleSystem: particleSystem)
                    ModeButton(title: "🌍 Gravity", mode: .gravity, particleSystem: particleSystem)
                    ModeButton(title: "🧲 Attract", mode: .attract, particleSystem: particleSystem)
                    ModeButton(title: "🌀 Spiral", mode: .spiral, particleSystem: particleSystem)
                    ModeButton(title: "🎆 Fireworks", mode: .fireworks, particleSystem: particleSystem)
                }

                Divider()
                    .background(Color.white.opacity(0.3))
                    .padding(.vertical, 10)

                // Color Schemes
                Text("Color Themes")
                    .font(.headline)
                    .foregroundColor(.white.opacity(0.9))

                ScrollView {
                    VStack(spacing: 12) {
                        ForEach(colorSchemes.indices, id: \.self) { index in
                            ColorSchemeButton(
                                name: colorSchemes[index].name,
                                colors: colorSchemes[index].colors,
                                particleSystem: particleSystem
                            )
                        }
                    }
                }

                Divider()
                    .background(Color.white.opacity(0.3))
                    .padding(.vertical, 10)

                // Clear button
                Button(action: {
                    particleSystem.clear()
                }) {
                    HStack {
                        Image(systemName: "trash")
                        Text("Clear All Particles")
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color.red.opacity(0.3))
                    )
                    .foregroundColor(.white)
                }

                Spacer()
            }
            .padding(25)
            .frame(width: 320)
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color.black.opacity(0.8))
                    .blur(radius: 20)
            )
            .padding(.trailing)
        }
    }
}

struct ModeButton: View {
    let title: String
    let mode: ParticleMode
    @ObservedObject var particleSystem: ParticleSystem

    var body: some View {
        Button(action: {
            particleSystem.mode = mode
        }) {
            Text(title)
                .frame(maxWidth: .infinity)
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(particleSystem.mode == mode ?
                              Color.blue.opacity(0.6) :
                              Color.white.opacity(0.1))
                )
                .foregroundColor(.white)
        }
    }
}

struct ColorSchemeButton: View {
    let name: String
    let colors: [Color]
    @ObservedObject var particleSystem: ParticleSystem

    var body: some View {
        Button(action: {
            particleSystem.colorScheme = colors
        }) {
            HStack {
                Text(name)
                    .foregroundColor(.white)

                Spacer()

                HStack(spacing: 4) {
                    ForEach(colors.indices, id: \.self) { index in
                        Circle()
                            .fill(colors[index])
                            .frame(width: 20, height: 20)
                    }
                }
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(particleSystem.colorScheme == colors ?
                          Color.blue.opacity(0.6) :
                          Color.white.opacity(0.1))
            )
        }
    }
}
