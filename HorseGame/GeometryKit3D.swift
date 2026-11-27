import SceneKit
import UIKit

/// Dense loft / ribbon helpers for organic Ride and Rescue–graceful silhouettes.
/// Builds real subdivided SCNGeometry — not runtime box/capsule stacks for primary volumes.
enum GeometryKit3D {
    struct Station {
        var x: Float
        var cy: Float
        var rx: Float
        var ry: Float
        var sag: Float = 0
    }

    /// Dense closed loft along +X with belly sag, smooth normals, optional end caps.
    static func loft(
        _ stations: [Station],
        radial: Int = 48,
        material: SCNMaterial,
        capEnds: Bool = true
    ) -> SCNGeometry {
        var positions: [Float] = []
        var normals: [Float] = []
        var colors: [Float] = []
        var indices: [Int32] = []
        let R = radial
        positions.reserveCapacity(stations.count * R * 3)

        for s in stations {
            for r in 0..<R {
                let a = Float(r) / Float(R) * (.pi * 2)
                let ca = cos(a)
                let sa = sin(a)
                let sagY = s.sag * max(0, -sa)
                let py = s.cy + sa * s.ry - sagY
                let pz = ca * s.rx
                positions.append(contentsOf: [s.x, py, pz])
                var nx: Float = 0
                var ny = sa / max(0.001, s.ry)
                var nz = ca / max(0.001, s.rx)
                let len = max(0.001, sqrt(nx * nx + ny * ny + nz * nz))
                nx /= len; ny /= len; nz /= len
                normals.append(contentsOf: [nx, ny, nz])
                // Soft AO-like underside darken via vertex color
                let shade = 0.78 + 0.22 * max(0, sa)
                colors.append(contentsOf: [shade, shade * 0.98, shade * 0.95, 1])
            }
        }

        for si in 1..<stations.count {
            let prev = Int32((si - 1) * R)
            let curr = Int32(si * R)
            for r in 0..<R {
                let r2 = Int32((r + 1) % R)
                let a = prev + Int32(r)
                let b = prev + r2
                let c = curr + Int32(r)
                let d = curr + r2
                indices.append(contentsOf: [a, b, c, b, d, c])
            }
        }

        if capEnds, let first = stations.first, let last = stations.last {
            let startCenter = Int32(positions.count / 3)
            positions.append(contentsOf: [first.x, first.cy, 0])
            normals.append(contentsOf: [-1, 0, 0])
            colors.append(contentsOf: [0.9, 0.88, 0.86, 1])
            for r in 0..<R {
                let r2 = Int32((r + 1) % R)
                indices.append(contentsOf: [startCenter, Int32(r), r2])
            }
            let endCenter = Int32(positions.count / 3)
            let base = Int32((stations.count - 1) * R)
            positions.append(contentsOf: [last.x, last.cy, 0])
            normals.append(contentsOf: [1, 0, 0])
            colors.append(contentsOf: [0.9, 0.88, 0.86, 1])
            for r in 0..<R {
                let r2 = Int32((r + 1) % R)
                indices.append(contentsOf: [endCenter, base + r2, base + Int32(r)])
            }
        }

        let vCount = positions.count / 3
        let posData = positions.withUnsafeBufferPointer { Data(buffer: $0) }
        let nrmData = normals.withUnsafeBufferPointer { Data(buffer: $0) }
        let colData = colors.withUnsafeBufferPointer { Data(buffer: $0) }
        let src = SCNGeometrySource(
            data: posData, semantic: .vertex, vectorCount: vCount,
            usesFloatComponents: true, componentsPerVector: 3,
            bytesPerComponent: MemoryLayout<Float>.size, dataOffset: 0,
            dataStride: MemoryLayout<Float>.size * 3
        )
        let nrm = SCNGeometrySource(
            data: nrmData, semantic: .normal, vectorCount: vCount,
            usesFloatComponents: true, componentsPerVector: 3,
            bytesPerComponent: MemoryLayout<Float>.size, dataOffset: 0,
            dataStride: MemoryLayout<Float>.size * 3
        )
        let col = SCNGeometrySource(
            data: colData, semantic: .color, vectorCount: vCount,
            usesFloatComponents: true, componentsPerVector: 4,
            bytesPerComponent: MemoryLayout<Float>.size, dataOffset: 0,
            dataStride: MemoryLayout<Float>.size * 4
        )
        let elem = SCNGeometryElement(indices: indices, primitiveType: .triangles)
        let geo = SCNGeometry(sources: [src, nrm, col], elements: [elem])
        geo.firstMaterial = material
        geo.firstMaterial?.isDoubleSided = false
        return geo
    }

    static func densify(_ ctrl: [Station], count: Int) -> [Station] {
        guard ctrl.count >= 2, count > 2 else { return ctrl }
        var out: [Station] = []
        let x0 = ctrl.first!.x
        let x1 = ctrl.last!.x
        for j in 0..<count {
            let x = x0 + (x1 - x0) * Float(j) / Float(count - 1)
            out.append(sample(ctrl, at: x))
        }
        return out
    }

    private static func sample(_ tab: [Station], at x: Float) -> Station {
        var i = 0
        while i < tab.count - 2 && x < tab[i + 1].x { i += 1 }
        let a = tab[i]
        let b = tab[min(i + 1, tab.count - 1)]
        let pa = tab[max(0, i - 1)]
        let pb = tab[min(tab.count - 1, i + 2)]
        let h = a.x - b.x
        guard abs(h) > 1e-5 else { return a }
        let t = (a.x - x) / h
        let t2 = t * t
        let t3 = t2 * t
        func herm(_ col: (Station) -> Float) -> Float {
            let ma = ((col(b) - col(pa)) / (pa.x - b.x)) * h
            let mb = ((col(pb) - col(a)) / (a.x - pb.x)) * h
            return (2 * t3 - 3 * t2 + 1) * col(a)
                + (t3 - 2 * t2 + t) * ma
                + (-2 * t3 + 3 * t2) * col(b)
                + (t3 - t2) * mb
        }
        return Station(
            x: x,
            cy: herm(\.cy),
            rx: max(0.008, herm(\.rx)),
            ry: max(0.012, herm(\.ry)),
            sag: max(0, herm(\.sag))
        )
    }

    /// Soft capsule only for secondary bits (socks, fingers) — not primary horse body.
    static func softCapsule(radius: CGFloat, height: CGFloat, material: SCNMaterial) -> SCNNode {
        let geo = SCNCapsule(capRadius: radius, height: height)
        let n = SCNNode(geometry: geo)
        n.geometry?.firstMaterial = material
        n.castsShadow = true
        return n
    }

    /// Grass / mane / leaf ribbon card (double-sided plane).
    static func ribbonCard(width: CGFloat, height: CGFloat, material: SCNMaterial) -> SCNNode {
        let plane = SCNPlane(width: width, height: height)
        let n = SCNNode(geometry: plane)
        n.geometry?.firstMaterial = material
        n.geometry?.firstMaterial?.isDoubleSided = true
        n.castsShadow = true
        return n
    }
}
