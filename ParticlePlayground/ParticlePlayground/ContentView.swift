//
//  ContentView.swift
//  ParticlePlayground
//
//  Main interactive particle canvas
//

import SwiftUI

struct ContentView: View {
    @StateObject private var particleSystem = ParticleSystem()
    @State private var showSettings = false
    @State private var timer: Timer?

    var body: some View {
        ZStack {
            // Background gradient
            LinearGradient(
                gradient: Gradient(colors: [Color.black, Color(red: 0.1, green: 0.1, blue: 0.2)]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            // Particle canvas
            Canvas { context, size in
                for particle in particleSystem.particles {
                    let rect = CGRect(
                        x: particle.position.x - particle.size / 2,
                        y: particle.position.y - particle.size / 2,
                        width: particle.size,
                        height: particle.size
                    )

                    var path = Circle().path(in: rect)

                    context.fill(
                        path,
                        with: .color(particle.color.opacity(particle.alpha))
                    )

                    // Add glow effect
                    context.fill(
                        path,
                        with: .color(particle.color.opacity(particle.alpha * 0.3))
                    )
                }
            }
            .gesture(
                DragGesture(minimumDistance: 0)
                    .onChanged { value in
                        particleSystem.attractionPoint = value.location
                        particleSystem.addParticles(at: value.location, count: 3)
                    }
                    .onEnded { _ in
                        particleSystem.attractionPoint = nil
                    }
            )

            // UI Overlay
            VStack {
                HStack {
                    Text("Particle Playground")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .shadow(color: .blue, radius: 10)

                    Spacer()

                    Button(action: {
                        showSettings.toggle()
                    }) {
                        Image(systemName: "slider.horizontal.3")
                            .font(.title2)
                            .foregroundColor(.white)
                            .padding(12)
                            .background(
                                Circle()
                                    .fill(Color.white.opacity(0.2))
                                    .blur(radius: 10)
                            )
                    }
                }
                .padding()

                Spacer()

                // Mode indicator
                Text(modeDescription)
                    .font(.headline)
                    .foregroundColor(.white.opacity(0.8))
                    .padding(.horizontal, 20)
                    .padding(.vertical, 10)
                    .background(
                        Capsule()
                            .fill(Color.white.opacity(0.1))
                            .blur(radius: 5)
                    )
                    .padding(.bottom, 30)
            }

            // Settings panel
            if showSettings {
                SettingsView(
                    particleSystem: particleSystem,
                    isPresented: $showSettings
                )
                .transition(.move(edge: .trailing))
            }
        }
        .onAppear {
            startUpdateTimer()
        }
        .onDisappear {
            stopUpdateTimer()
        }
        .animation(.easeInOut, value: showSettings)
    }

    private var modeDescription: String {
        switch particleSystem.mode {
        case .fountain: return "⛲ Fountain Mode"
        case .explosion: return "💥 Explosion Mode"
        case .gravity: return "🌍 Gravity Mode"
        case .attract: return "🧲 Attract Mode"
        case .spiral: return "🌀 Spiral Mode"
        case .fireworks: return "🎆 Fireworks Mode"
        }
    }

    private func startUpdateTimer() {
        timer = Timer.scheduledTimer(withTimeInterval: 1/60, repeats: true) { _ in
            particleSystem.update()
        }
    }

    private func stopUpdateTimer() {
        timer?.invalidate()
        timer = nil
    }
}

#Preview {
    ContentView()
}
