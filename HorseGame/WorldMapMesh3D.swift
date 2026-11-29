import Foundation
import SceneKit
import UIKit
import simd

/// Vertex-colored merged mesh: one draw call per map layer (thousands of trees / densify parts).
struct WorldMapMesh3D {
    private(set) var positions: [SCNVector3] = []
    private(set) var normals: [SCNVector3] = []
    private(set) var colors: [Float] = []
    private(set) var indices: [UInt32] = []

    var isEmpty: Bool { indices.isEmpty }
    var vertexCount: Int { positions.count }

    @discardableResult
    mutating func vertex(_ p: SIMD3<Float>, _ n: SIMD3<Float>, _ c: SIMD4<Float>) -> UInt32 {
        let index = UInt32(positions.count)
        positions.append(SCNVector3(p.x, p.y, p.z))
        let len = simd_length(n)
        let nn = len > 0 ? n / len : SIMD3<Float>(0, 1, 0)
        normals.append(SCNVector3(nn.x, nn.y, nn.z))
        colors.append(contentsOf: [c.x, c.y, c.z, c.w])
        return index
    }

    mutating func triangle(_ a: UInt32, _ b: UInt32, _ c: UInt32) {
        indices.append(contentsOf: [a, b, c])
    }

    static func rgba(_ c: SIMD3<Float>, _ a: Float = 1) -> SIMD4<Float> { SIMD4(c.x, c.y, c.z, a) }

    /// Indexed grid with caller-supplied positions / normals / colors (row-major, `cols` per row).
    mutating func grid(rows: Int, cols: Int, position: (Int, Int) -> SIMD3<Float>,
                       normal: (Int, Int) -> SIMD3<Float>, color: (Int, Int) -> SIMD4<Float>) {
        let base = UInt32(positions.count)
        for r in 0..<rows {
            for c in 0..<cols {
                vertex(position(r, c), normal(r, c), color(r, c))
            }
        }
        let w = UInt32(cols)
        for r in 0..<(rows - 1) {
            for c in 0..<(cols - 1) {
                let i = base + UInt32(r) * w + UInt32(c)
                triangle(i, i + w, i + 1)
                triangle(i + 1, i + w, i + w + 1)
            }
        }
    }

    mutating func ellipsoid(center: SIMD3<Float>, radii: SIMD3<Float>, color: SIMD4<Float>,
                            segments: Int = 7, rings: Int = 4) {
        let base = UInt32(positions.count)
        for r in 0...rings {
            let v = Float(r) / Float(rings)
            let phi = v * .pi
            for s in 0...segments {
                let u = Float(s) / Float(segments)
                let theta = u * 2 * .pi
                let unit = SIMD3<Float>(sin(phi) * cos(theta), cos(phi), sin(phi) * sin(theta))
                vertex(center + unit * radii, unit / radii, color)
            }
        }
        let w = UInt32(segments + 1)
        for r in 0..<rings {
            for s in 0..<segments {
                let i = base + UInt32(r) * w + UInt32(s)
                triangle(i, i + 1, i + w)
                triangle(i + 1, i + w + 1, i + w)
            }
        }
    }

    /// Six-vertex blob — the cheapest closed shape for budgeted densify clumps.
    mutating func octahedron(center: SIMD3<Float>, radii: SIMD3<Float>, color: SIMD4<Float>) {
        let axes: [SIMD3<Float>] = [
            SIMD3(1, 0, 0), SIMD3(-1, 0, 0), SIMD3(0, 1, 0), SIMD3(0, -1, 0), SIMD3(0, 0, 1), SIMD3(0, 0, -1),
        ]
        let base = UInt32(positions.count)
        for a in axes {
            vertex(center + a * radii, a, color)
        }
        let faces: [(UInt32, UInt32, UInt32)] = [
            (0, 2, 4), (4, 2, 1), (1, 2, 5), (5, 2, 0), (0, 4, 3), (4, 1, 3), (1, 5, 3), (5, 0, 3),
        ]
        for f in faces {
            triangle(base + f.0, base + f.1, base + f.2)
        }
    }

    /// Open-bottom cone (pine canopy, roof spire).
    mutating func cone(base: SIMD3<Float>, radius: Float, height: Float, color: SIMD4<Float>,
                       segments: Int = 7, tipColor: SIMD4<Float>? = nil) {
        let tip = base + SIMD3(0, height, 0)
        let start = UInt32(positions.count)
        let slope = radius / max(height, 0.001)
        for s in 0...segments {
            let a = Float(s) / Float(segments) * 2 * .pi
            let dir = SIMD3<Float>(cos(a), 0, sin(a))
            let n = SIMD3<Float>(dir.x, slope, dir.z)
            vertex(base + dir * radius, n, color)
            vertex(tip, n, tipColor ?? color)
        }
        for s in 0..<UInt32(segments) {
            let i = start + s * 2
            triangle(i, i + 1, i + 2)
            triangle(i + 2, i + 1, i + 3)
        }
    }

    /// Side wall plus top cap.
    mutating func cylinder(base: SIMD3<Float>, radius: Float, height: Float, color: SIMD4<Float>,
                           segments: Int = 6, topColor: SIMD4<Float>? = nil) {
        let start = UInt32(positions.count)
        for s in 0...segments {
            let a = Float(s) / Float(segments) * 2 * .pi
            let dir = SIMD3<Float>(cos(a), 0, sin(a))
            vertex(base + dir * radius, dir, color)
            vertex(base + dir * radius + SIMD3(0, height, 0), dir, color)
        }
        for s in 0..<UInt32(segments) {
            let i = start + s * 2
            triangle(i, i + 1, i + 2)
            triangle(i + 2, i + 1, i + 3)
        }
        let top = base + SIMD3(0, height, 0)
        let up = SIMD3<Float>(0, 1, 0)
        let cap = topColor ?? color
        let center = vertex(top, up, cap)
        let ringStart = UInt32(positions.count)
        for s in 0...segments {
            let a = Float(s) / Float(segments) * 2 * .pi
            vertex(top + SIMD3(cos(a), 0, sin(a)) * radius, up, cap)
        }
        for s in 0..<UInt32(segments) {
            triangle(center, ringStart + s + 1, ringStart + s)
        }
    }

    /// Axis-aligned box rotated by `yaw` around Y; `base` is the bottom center.
    mutating func box(base: SIMD3<Float>, size: SIMD3<Float>, yaw: Float = 0, color: SIMD4<Float>,
                      topColor: SIMD4<Float>? = nil) {
        let c = cos(yaw), s = sin(yaw)
        func rot(_ v: SIMD3<Float>) -> SIMD3<Float> { SIMD3(v.x * c - v.z * s, v.y, v.x * s + v.z * c) }
        let h = size / 2
        let faces: [(n: SIMD3<Float>, u: SIMD3<Float>, v: SIMD3<Float>)] = [
            (SIMD3(1, 0, 0), SIMD3(0, 0, 1), SIMD3(0, 1, 0)),
            (SIMD3(-1, 0, 0), SIMD3(0, 0, -1), SIMD3(0, 1, 0)),
            (SIMD3(0, 0, 1), SIMD3(-1, 0, 0), SIMD3(0, 1, 0)),
            (SIMD3(0, 0, -1), SIMD3(1, 0, 0), SIMD3(0, 1, 0)),
            (SIMD3(0, 1, 0), SIMD3(1, 0, 0), SIMD3(0, 0, 1)),
        ]
        let center = base + SIMD3(0, h.y, 0)
        for f in faces {
            let col = f.n.y > 0 ? (topColor ?? color) : color
            let fc = f.n * h
            let du = f.u * h
            let dv = f.v * h
            let i0 = vertex(center + rot(fc - du - dv), rot(f.n), col)
            let i1 = vertex(center + rot(fc + du - dv), rot(f.n), col)
            let i2 = vertex(center + rot(fc + du + dv), rot(f.n), col)
            let i3 = vertex(center + rot(fc - du + dv), rot(f.n), col)
            triangle(i0, i2, i1)
            triangle(i0, i3, i2)
        }
    }

    /// Four-sided hip roof over a box footprint.
    mutating func roof(base: SIMD3<Float>, width: Float, depth: Float, height: Float, yaw: Float,
                       color: SIMD4<Float>) {
        let c = cos(yaw), s = sin(yaw)
        func rot(_ v: SIMD3<Float>) -> SIMD3<Float> { SIMD3(v.x * c - v.z * s, v.y, v.x * s + v.z * c) }
        let hw = width / 2 * 1.08, hd = depth / 2 * 1.08
        let corners: [SIMD3<Float>] = [
            SIMD3(-hw, 0, -hd), SIMD3(hw, 0, -hd), SIMD3(hw, 0, hd), SIMD3(-hw, 0, hd),
        ]
        let apex = base + SIMD3(0, height, 0)
        for k in 0..<4 {
            let a = base + rot(corners[k])
            let b = base + rot(corners[(k + 1) % 4])
            let n = simd_cross(b - a, apex - a)
            let i0 = vertex(a, -n, color)
            let i1 = vertex(b, -n, color)
            let i2 = vertex(apex, -n, color)
            triangle(i0, i2, i1)
        }
    }

    mutating func torus(center: SIMD3<Float>, ring: Float, pipe: Float, color: SIMD4<Float>,
                        segments: Int = 16, sides: Int = 6) {
        let start = UInt32(positions.count)
        for s in 0...segments {
            let a = Float(s) / Float(segments) * 2 * .pi
            let dir = SIMD3<Float>(cos(a), 0, sin(a))
            for k in 0...sides {
                let b = Float(k) / Float(sides) * 2 * .pi
                let n = dir * cos(b) + SIMD3(0, sin(b), 0)
                vertex(center + dir * ring + n * pipe, n, color)
            }
        }
        let w = UInt32(sides + 1)
        for s in 0..<UInt32(segments) {
            for k in 0..<UInt32(sides) {
                let i = start + s * w + k
                triangle(i, i + 1, i + w)
                triangle(i + 1, i + w + 1, i + w)
            }
        }
    }

    /// Flat disc following `heightAt`, lifted by `lift`.
    mutating func disc(center: SIMD2<Float>, radius: Float, color: SIMD4<Float>, lift: Float,
                       segments: Int = 24, heightAt: (Float, Float) -> Float) {
        let up = SIMD3<Float>(0, 1, 0)
        let mid = vertex(SIMD3(center.x, heightAt(center.x, center.y) + lift, center.y), up, color)
        let start = UInt32(positions.count)
        for s in 0...segments {
            let a = Float(s) / Float(segments) * 2 * .pi
            let x = center.x + cos(a) * radius, z = center.y + sin(a) * radius
            vertex(SIMD3(x, heightAt(x, z) + lift, z), up, color)
        }
        for s in 0..<UInt32(segments) {
            triangle(mid, start + s + 1, start + s)
        }
    }

    /// Rotated rectangle draped on the terrain (crop fields, arenas, plazas).
    mutating func patch(center: SIMD2<Float>, size: SIMD2<Float>, yaw: Float, color: SIMD4<Float>,
                        lift: Float, steps: Int = 3, heightAt: (Float, Float) -> Float) {
        let c = cos(yaw), s = sin(yaw)
        let n = steps + 1
        grid(rows: n, cols: n, position: { r, k in
            let u = (Float(k) / Float(steps) - 0.5) * size.x
            let v = (Float(r) / Float(steps) - 0.5) * size.y
            let x = center.x + u * c - v * s
            let z = center.y + u * s + v * c
            return SIMD3(x, heightAt(x, z) + lift, z)
        }, normal: { _, _ in SIMD3(0, 1, 0) }, color: { _, _ in color })
    }

    /// Ribbon along a polyline draped on the terrain (roads, track lanes, rails).
    mutating func ribbon(points: [SIMD2<Float>], width: Float, color: SIMD4<Float>, lift: Float,
                         heightAt: (Float, Float) -> Float) {
        guard points.count >= 2 else { return }
        var left: [SIMD3<Float>] = []
        var right: [SIMD3<Float>] = []
        for (k, p) in points.enumerated() {
            let prev = points[max(0, k - 1)]
            let next = points[min(points.count - 1, k + 1)]
            var d = next - prev
            let len = simd_length(d)
            d = len > 0 ? d / len : SIMD2(1, 0)
            let side = SIMD2<Float>(-d.y, d.x) * (width / 2)
            let l = p + side, r = p - side
            left.append(SIMD3(l.x, heightAt(l.x, l.y) + lift, l.y))
            right.append(SIMD3(r.x, heightAt(r.x, r.y) + lift, r.y))
        }
        grid(rows: points.count, cols: 2, position: { r, c in c == 0 ? left[r] : right[r] },
             normal: { _, _ in SIMD3(0, 1, 0) }, color: { _, _ in color })
    }

    func makeGeometry(lighting: SCNMaterial.LightingModel = .lambert) -> SCNGeometry {
        let vertexSource = SCNGeometrySource(vertices: positions)
        let normalSource = SCNGeometrySource(normals: normals)
        let colorData = colors.withUnsafeBufferPointer { Data(buffer: $0) }
        let colorSource = SCNGeometrySource(
            data: colorData,
            semantic: .color,
            vectorCount: positions.count,
            usesFloatComponents: true,
            componentsPerVector: 4,
            bytesPerComponent: MemoryLayout<Float>.size,
            dataOffset: 0,
            dataStride: MemoryLayout<Float>.size * 4
        )
        let element = SCNGeometryElement(indices: indices, primitiveType: .triangles)
        let geometry = SCNGeometry(sources: [vertexSource, normalSource, colorSource], elements: [element])
        let material = SCNMaterial()
        material.lightingModel = lighting
        material.diffuse.contents = UIColor.white
        material.isDoubleSided = true
        geometry.materials = [material]
        return geometry
    }

    func makeNode(name: String, lighting: SCNMaterial.LightingModel = .lambert) -> SCNNode {
        let node = SCNNode(geometry: isEmpty ? nil : makeGeometry(lighting: lighting))
        node.name = name
        return node
    }
}

/// Deterministic layout RNG so the map (and its screenshots) are stable run to run.
struct WorldMapRNG {
    private var state: UInt64

    init(seed: UInt64) { state = seed &* 0x9E3779B97F4A7C15 | 1 }

    mutating func next() -> Float {
        state = state &* 6364136223846793005 &+ 1442695040888963407
        return Float(state >> 40) / Float(1 << 24)
    }

    mutating func range(_ a: Float, _ b: Float) -> Float { a + (b - a) * next() }
}
