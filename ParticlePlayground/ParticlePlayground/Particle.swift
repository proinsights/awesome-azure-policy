//
//  Particle.swift
//  ParticlePlayground
//
//  Individual particle with physics properties
//

import SwiftUI

struct Particle: Identifiable {
    let id = UUID()
    var position: CGPoint
    var velocity: CGVector
    var acceleration: CGVector
    var size: CGFloat
    var color: Color
    var life: Double
    var maxLife: Double
    var alpha: Double

    init(position: CGPoint, velocity: CGVector = .zero, size: CGFloat = 5, color: Color = .white, life: Double = 1.0) {
        self.position = position
        self.velocity = velocity
        self.acceleration = CGVector(dx: 0, dy: 0)
        self.size = size
        self.color = color
        self.life = life
        self.maxLife = life
        self.alpha = 1.0
    }

    mutating func update(deltaTime: Double) {
        // Update velocity with acceleration
        velocity.dx += acceleration.dx * deltaTime
        velocity.dy += acceleration.dy * deltaTime

        // Apply drag
        velocity.dx *= 0.99
        velocity.dy *= 0.99

        // Update position with velocity
        position.x += velocity.dx * deltaTime
        position.y += velocity.dy * deltaTime

        // Update life
        life -= deltaTime
        alpha = max(0, life / maxLife)

        // Reset acceleration
        acceleration = .zero
    }

    mutating func applyForce(_ force: CGVector) {
        acceleration.dx += force.dx
        acceleration.dy += force.dy
    }

    func isAlive() -> Bool {
        return life > 0
    }
}
