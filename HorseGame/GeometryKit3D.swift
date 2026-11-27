import SceneKit
import UIKit

/// Dense loft / soft-capsule helpers for Ride and Rescue–graceful silhouettes.
enum GeometryKit3D {
    struct Station {
        var x: Float
        var cy: Float
        var rx: Float
        var ry: Float
        var sag: Float = 0
    }

    static func loft(_ stations: [Station], radial: Int = 36, material: SCNMaterial) -> SCNGeometry {
        var positions: [Float] = []
        var normals: [Float] = []
        var colors: [Float] = []
        var indices: [Int32] = []
        positions.reserveCapacity(stations.count * radial * 3)
        normals.reserveCapacity(stations.count * radial * 3)

        for (si, s) in stations.enumerated() {
            for r in 0..<radial {
                let a = Float(r) / Float(radial) * (.pi * 2)
                let ca = cos(a)
                let sa = sin(a)
                // Slight belly sag on lower hemisphere
                let sagY = s.sag * max(0, -sa)
                let py = s.cy + sa * s.ry - sagY
                let pz = ca * s.rx
                positions.append(contentsOf: [s.x, py, pz])
                // Analytic ellipse normal
                var nx: Float = 0
                var ny = sa / max(0.001, s.ry)
                var nz = ca / max(0.001, s.rx)
                let len = max(0.001, sqrt(nx * nx + ny * ny + nz * nz))
                nx /= len; ny /= len; nz /= len
                normals.append(contentsOf: [nx, ny, nz])
                // Soft underside darken (vertex color)
                let shade = 0.72 + 0.28 * max(0, sa)
                colors.append(contentsOf: [shade, shade, shade, 1])
            }
            if si > 0 {
                let prev = Int32((si - 1) * radial)
                let curr = Int32(si * radial)
                for r in 0..<radial {
                    let r2 = Int32((r + 1) % radial)
                    let a = prev + Int32(r)
                    let b = prev + r2
                    let c = curr + Int32(r)
                    let d = curr + r2
                    indices.append(contentsOf: [a, c, b, b, c, d])
                }
            }
        }

        let vCount = stations.count * radial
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

    /// Hermite subsample stations for denser loft skin.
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
        return Station(x: x, cy: herm(\.cy), rx: max(0.008, herm(\.rx)), ry: max(0.012, herm(\.ry)), sag: max(0, herm(\.sag)))
    }

    static func softCapsule(radius: CGFloat, height: CGFloat, material: SCNMaterial) -> SCNNode {
        let geo = SCNCapsule(capRadius: radius, height: height)
        let n = SCNNode(geometry: geo)
        n.geometry?.firstMaterial = material
        n.castsShadow = true
        return n
    }
}
