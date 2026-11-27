import SceneKit
import UIKit

/// Immersive SceneKit Morgan — lofted Ride and Rescue proportions (connected, not chunky).
final class Horse3DNode: SCNNode {
    private(set) var gait: Gait = .halt
    var headingYaw: Float = 0
    private var phase: Float = 0
    private var coat: MorganCoat
    private let bodyRoot = SCNNode()
    private let neckNode = SCNNode()
    private let maneNode = SCNNode()
    private let tailRoot = SCNNode()
    private var legNodes: [SCNNode] = []
    private var coatMats: [SCNMaterial] = []

    /// Body control stations: x, cy, rx, ry (meters) — slender Morgan silhouette.
    private static let bodyCtrl: [(Float, Float, Float, Float)] = [
        (0.95, 1.10, 0.02, 0.04),
        (0.88, 1.13, 0.08, 0.14),
        (0.78, 1.16, 0.14, 0.24),
        (0.62, 1.18, 0.19, 0.32),
        (0.42, 1.19, 0.21, 0.34),
        (0.20, 1.18, 0.21, 0.33),
        (0.00, 1.18, 0.21, 0.31),
        (-0.20, 1.19, 0.20, 0.29),
        (-0.42, 1.20, 0.20, 0.30),
        (-0.58, 1.20, 0.19, 0.29),
        (-0.72, 1.17, 0.15, 0.23),
        (-0.84, 1.13, 0.08, 0.12),
        (-0.90, 1.11, 0.03, 0.05),
    ]

    init(coat: MorganCoat) {
        self.coat = coat
        super.init()
        name = "horse3d"
        build()
        apply(coat: coat)
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    func setGait(_ next: Gait) { gait = next }

    func apply(coat: MorganCoat) {
        self.coat = coat
        let colors = RanchPalette.coat(coat)
        for m in coatMats { m.diffuse.contents = colors.body }
        maneNode.enumerateChildNodes { n, _ in
            n.geometry?.firstMaterial?.diffuse.contents = colors.mane
        }
        tailRoot.enumerateChildNodes { n, _ in
            n.geometry?.firstMaterial?.diffuse.contents = colors.mane
        }
    }

    func update(deltaTime: Float) {
        eulerAngles.y = headingYaw
        let hz = Float(gait.strideHz)
        if hz > 0.01 {
            phase += deltaTime * hz * (.pi * 2)
            let amp: Float = gait == .gallop ? 0.42 : gait == .piaffe ? 0.36 : gait == .canter ? 0.32 : 0.22
            for (i, leg) in legNodes.enumerated() {
                let offset: Float
                switch gait {
                case .halt: offset = 0
                case .walk, .trot, .passage: offset = (i == 0 || i == 3) ? 0 : .pi
                case .piaffe: offset = Float(i) * (.pi / 2)
                case .pirouette: offset = Float(i) * 0.4
                case .canter, .gallop: offset = Float(i) * 0.55
                }
                leg.eulerAngles.x = sin(phase + offset) * amp
            }
            bodyRoot.position.y = sin(phase * 0.5) * (gait == .gallop ? 0.04 : 0.02)
            neckNode.eulerAngles.x = (gait == .pirouette ? -0.14 : -0.06) + sin(phase * 0.35) * 0.03
            tailRoot.eulerAngles.z = 0.35 + sin(phase * 0.7) * 0.08
        } else {
            for leg in legNodes { leg.eulerAngles.x = 0 }
            bodyRoot.position.y = 0
            neckNode.eulerAngles.x = -0.08
            tailRoot.eulerAngles.z = 0.4
        }
    }

    private func build() {
        let colors = RanchPalette.coat(coat)
        let bodyMat = Materials3D.satin(colors.body, roughness: 0.36, metalness: 0.06)
        let maneMat = Materials3D.satin(colors.mane, roughness: 0.58)
        let hoofMat = Materials3D.matte(UIColor(white: 0.12, alpha: 1), roughness: 0.9)
        coatMats = [bodyMat]

        if let loft = Self.makeLoft(stations: Self.bodyCtrl, radial: 28, material: bodyMat) {
            let loftNode = SCNNode(geometry: loft)
            loftNode.castsShadow = true
            bodyRoot.addChildNode(loftNode)
        }

        // Chest / haunch soft masses
        let chest = SCNNode(geometry: SCNSphere(radius: 0.24))
        chest.geometry?.firstMaterial = bodyMat
        chest.scale = SCNVector3(0.9, 0.95, 1.2)
        chest.position = SCNVector3(0.42, 1.16, 0)
        bodyRoot.addChildNode(chest)

        let haunch = SCNNode(geometry: SCNSphere(radius: 0.26))
        haunch.geometry?.firstMaterial = bodyMat
        haunch.scale = SCNVector3(0.95, 1.05, 1.15)
        haunch.position = SCNVector3(-0.5, 1.16, 0)
        bodyRoot.addChildNode(haunch)

        // Neck loft
        neckNode.position = SCNVector3(0.55, 1.28, 0)
        let neckGeo = SCNCapsule(capRadius: 0.105, height: 0.52)
        let neckMesh = SCNNode(geometry: neckGeo)
        neckMesh.geometry?.firstMaterial = bodyMat
        neckMesh.eulerAngles.z = -0.95
        neckMesh.position = SCNVector3(0.12, 0.18, 0)
        neckNode.addChildNode(neckMesh)

        let head = SCNNode(geometry: SCNSphere(radius: 0.13))
        head.geometry?.firstMaterial = bodyMat
        head.scale = SCNVector3(1.4, 0.88, 0.72)
        head.position = SCNVector3(0.38, 0.28, 0)
        neckNode.addChildNode(head)

        let muzzle = SCNNode(geometry: SCNCapsule(capRadius: 0.05, height: 0.2))
        muzzle.geometry?.firstMaterial = bodyMat
        muzzle.eulerAngles.z = .pi / 2
        muzzle.position = SCNVector3(0.56, 0.24, 0)
        neckNode.addChildNode(muzzle)

        for z in [-0.065, 0.065] as [Float] {
            let eye = SCNNode(geometry: SCNSphere(radius: 0.02))
            eye.geometry?.firstMaterial = Materials3D.matte(UIColor(white: 0.07, alpha: 1))
            eye.position = SCNVector3(0.42, 0.32, z)
            neckNode.addChildNode(eye)
            let lid = SCNNode(geometry: SCNSphere(radius: 0.024))
            lid.geometry?.firstMaterial = bodyMat
            lid.scale = SCNVector3(0.6, 0.35, 1)
            lid.position = SCNVector3(0.41, 0.34, z)
            neckNode.addChildNode(lid)
        }

        // Dense mane locks
        for i in 0..<12 {
            let lock = SCNNode(geometry: SCNCapsule(capRadius: 0.028, height: 0.36))
            lock.geometry?.firstMaterial = maneMat
            let t = Float(i) / 11
            lock.position = SCNVector3(0.08 + t * 0.22, 0.22 - t * 0.05, (t - 0.5) * 0.08)
            lock.eulerAngles.z = -0.55 - t * 0.35
            maneNode.addChildNode(lock)
        }
        maneNode.position = SCNVector3(0, 0, 0)
        neckNode.addChildNode(maneNode)
        bodyRoot.addChildNode(neckNode)

        // Tail locks
        tailRoot.position = SCNVector3(-0.78, 1.18, 0)
        for i in 0..<10 {
            let lock = SCNNode(geometry: SCNCapsule(capRadius: 0.03, height: 0.48))
            lock.geometry?.firstMaterial = maneMat
            lock.position = SCNVector3(-0.05, -0.05, (Float(i) - 4.5) * 0.02)
            lock.eulerAngles.z = 0.75 + Float(i) * 0.02
            tailRoot.addChildNode(lock)
        }
        bodyRoot.addChildNode(tailRoot)

        // Legs
        let legOffsets: [(Float, Float)] = [(0.34, 0.11), (0.34, -0.11), (-0.38, 0.12), (-0.38, -0.12)]
        for (x, z) in legOffsets {
            let root = SCNNode()
            root.position = SCNVector3(x, 0.95, z)
            let upper = SCNNode(geometry: SCNCapsule(capRadius: 0.042, height: 0.4))
            upper.geometry?.firstMaterial = bodyMat
            upper.position = SCNVector3(0, -0.22, 0)
            root.addChildNode(upper)
            let lower = SCNNode(geometry: SCNCapsule(capRadius: 0.032, height: 0.36))
            lower.geometry?.firstMaterial = bodyMat
            lower.position = SCNVector3(0, -0.42, 0)
            upper.addChildNode(lower)
            let hoof = SCNNode(geometry: SCNSphere(radius: 0.038))
            hoof.geometry?.firstMaterial = hoofMat
            hoof.scale = SCNVector3(1.15, 0.5, 1.35)
            hoof.position = SCNVector3(0, -0.22, 0.01)
            lower.addChildNode(hoof)
            if colors.socks {
                let sock = SCNNode(geometry: SCNCapsule(capRadius: 0.036, height: 0.14))
                sock.geometry?.firstMaterial = Materials3D.matte(UIColor(white: 0.93, alpha: 1))
                sock.position = SCNVector3(0, -0.12, 0)
                lower.addChildNode(sock)
            }
            bodyRoot.addChildNode(root)
            legNodes.append(root)
        }

        // Western saddle
        let seat = SCNNode(geometry: SCNBox(width: 0.3, height: 0.09, length: 0.34, chamferRadius: 0.025))
        seat.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.42, green: 0.26, blue: 0.16, alpha: 1), roughness: 0.52)
        seat.position = SCNVector3(0.02, 1.38, 0)
        bodyRoot.addChildNode(seat)
        let horn = SCNNode(geometry: SCNSphere(radius: 0.04))
        horn.geometry?.firstMaterial = seat.geometry?.firstMaterial
        horn.position = SCNVector3(0.12, 1.46, 0)
        bodyRoot.addChildNode(horn)

        addChildNode(bodyRoot)
        castsShadow = true
    }

    /// Build an elliptical loft along X from control stations.
    private static func makeLoft(
        stations: [(Float, Float, Float, Float)],
        radial: Int,
        material: SCNMaterial
    ) -> SCNGeometry? {
        guard stations.count >= 2 else { return nil }
        var positions: [SCNVector3] = []
        var normals: [SCNVector3] = []
        var indices: [Int32] = []

        for (si, s) in stations.enumerated() {
            let (x, cy, rx, ry) = s
            for r in 0..<radial {
                let a = Float(r) / Float(radial) * (.pi * 2)
                let py = cy + sin(a) * ry
                let pz = cos(a) * rx
                positions.append(SCNVector3(x, py, pz))
                let nx = 0 as Float
                let ny = sin(a) / max(0.001, ry)
                let nz = cos(a) / max(0.001, rx)
                let len = max(0.001, sqrt(nx * nx + ny * ny + nz * nz))
                normals.append(SCNVector3(nx / len, ny / len, nz / len))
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

        let posData = Data(bytes: positions, count: positions.count * MemoryLayout<SCNVector3>.stride)
        let normData = Data(bytes: normals, count: normals.count * MemoryLayout<SCNVector3>.stride)
        let src = SCNGeometrySource(
            data: posData,
            semantic: .vertex,
            vectorCount: positions.count,
            usesFloatComponents: true,
            componentsPerVector: 3,
            bytesPerComponent: MemoryLayout<Float>.size,
            dataOffset: 0,
            dataStride: MemoryLayout<SCNVector3>.stride
        )
        let nrm = SCNGeometrySource(
            data: normData,
            semantic: .normal,
            vectorCount: normals.count,
            usesFloatComponents: true,
            componentsPerVector: 3,
            bytesPerComponent: MemoryLayout<Float>.size,
            dataOffset: 0,
            dataStride: MemoryLayout<SCNVector3>.stride
        )
        let elem = SCNGeometryElement(indices: indices, primitiveType: .triangles)
        let geo = SCNGeometry(sources: [src, nrm], elements: [elem])
        geo.firstMaterial = material
        return geo
    }
}
