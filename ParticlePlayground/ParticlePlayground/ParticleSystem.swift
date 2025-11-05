//
//  ParticleSystem.swift
//  ParticlePlayground
//
//  Manages particle physics and effects
//

import SwiftUI

enum ParticleMode {
    case fountain
    case explosion
    case gravity
    case attract
    case spiral
    case fireworks
}

class ParticleSystem: ObservableObject {
    @Published var particles: [Particle] = []
    var mode: ParticleMode = .fountain
    var colorScheme: [Color] = [.blue, .purple, .pink, .cyan]
    var attractionPoint: CGPoint?
    private var lastUpdateTime: Date?

    func addParticles(at position: CGPoint, count: Int = 5) {
        let newParticles = (0..<count).map { _ in
            createParticle(at: position)
        }
        particles.append(contentsOf: newParticles)
    }

    private func createParticle(at position: CGPoint) -> Particle {
        let angle: Double
        let speed: Double
        let life: Double
        let size: CGFloat

        switch mode {
        case .fountain:
            angle = Double.random(in: -Double.pi/6 ... Double.pi/6) - Double.pi/2
            speed = Double.random(in: 100...200)
            life = Double.random(in: 1.5...3.0)
            size = CGFloat.random(in: 3...8)

        case .explosion:
            angle = Double.random(in: 0...(2 * Double.pi))
            speed = Double.random(in: 150...400)
            life = Double.random(in: 0.5...1.5)
            size = CGFloat.random(in: 4...10)

        case .gravity:
            angle = Double.random(in: 0...(2 * Double.pi))
            speed = Double.random(in: 50...150)
            life = Double.random(in: 2.0...4.0)
            size = CGFloat.random(in: 3...6)

        case .attract:
            angle = Double.random(in: 0...(2 * Double.pi))
            speed = Double.random(in: 50...100)
            life = Double.random(in: 3.0...5.0)
            size = CGFloat.random(in: 3...6)

        case .spiral:
            angle = Double.random(in: 0...(2 * Double.pi))
            speed = Double.random(in: 100...200)
            life = Double.random(in: 2.0...3.5)
            size = CGFloat.random(in: 3...7)

        case .fireworks:
            angle = Double.random(in: 0...(2 * Double.pi))
            speed = Double.random(in: 200...500)
            life = Double.random(in: 0.3...1.0)
            size = CGFloat.random(in: 2...6)
        }

        let velocity = CGVector(
            dx: cos(angle) * speed,
            dy: sin(angle) * speed
        )

        let color = colorScheme.randomElement() ?? .white

        return Particle(
            position: position,
            velocity: velocity,
            size: size,
            color: color,
            life: life
        )
    }

    func update() {
        let now = Date()
        let deltaTime = lastUpdateTime.map { now.timeIntervalSince($0) } ?? 0.016
        lastUpdateTime = now

        // Update all particles
        for i in particles.indices {
            particles[i].update(deltaTime: deltaTime)

            // Apply physics based on mode
            switch mode {
            case .gravity:
                let gravity = CGVector(dx: 0, dy: 200)
                particles[i].applyForce(gravity)

            case .attract:
                if let target = attractionPoint {
                    let dx = target.x - particles[i].position.x
                    let dy = target.y - particles[i].position.y
                    let distance = max(sqrt(dx * dx + dy * dy), 1)
                    let force = CGVector(
                        dx: (dx / distance) * 300,
                        dy: (dy / distance) * 300
                    )
                    particles[i].applyForce(force)
                }

            case .spiral:
                let centerX = attractionPoint?.x ?? 0
                let centerY = attractionPoint?.y ?? 0
                let dx = particles[i].position.x - centerX
                let dy = particles[i].position.y - centerY
                let distance = max(sqrt(dx * dx + dy * dy), 1)

                // Tangential force for spiral
                let tangentialForce = CGVector(
                    dx: -dy / distance * 200,
                    dy: dx / distance * 200
                )
                particles[i].applyForce(tangentialForce)

                // Slight inward force
                let inwardForce = CGVector(
                    dx: -dx / distance * 50,
                    dy: -dy / distance * 50
                )
                particles[i].applyForce(inwardForce)

            case .fireworks:
                let gravity = CGVector(dx: 0, dy: 150)
                particles[i].applyForce(gravity)

            default:
                break
            }
        }

        // Remove dead particles
        particles.removeAll { !$0.isAlive() }

        // Limit particle count for performance
        if particles.count > 2000 {
            particles.removeFirst(particles.count - 2000)
        }
    }

    func clear() {
        particles.removeAll()
    }
}
