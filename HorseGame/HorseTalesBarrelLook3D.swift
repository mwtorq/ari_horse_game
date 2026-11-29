import SceneKit
import UIKit

/// Soft HT barrel arena accents — cloverleaf barrels, timing poles, alley gates, dirt pads.
/// Sibling post-build only; complements ArenaLook without densify ownership.
enum HorseTalesBarrelLook3D {

    static func applyAll(on root: SCNNode) {
        addCloverleafBarrels(on: root)
        addTimingPoles(on: root)
        addAlleyGate(on: root)
        addBarrelDirtPads(on: root)
        addBarrelFlowerBuckets(on: root)
        addSpectatorRail(on: root)
        addPracticeBarrel(on: root)
        addBarrelEntryCones(on: root)
        polishBarrelMaterials(on: root)
    }

    // MARK: - Entry cones

    /// Soft entry cones flanking alley mouth.
    private static func addBarrelEntryCones(on root: SCNNode) {
        if root.childNode(withName: "htBarrelCones", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBarrelCones"
        let p = WorldCoords3D.place(.barrelArena)
        for xSign: Float in [-1, 1] {
            let cone = GeometryKit3D.entryCone(
                color: UIColor(red: 0.85, green: 0.45, blue: 0.2, alpha: 1)
            )
            cone.position = SCNVector3(p.x + xSign * 1.8, 0, p.z + 8.2)
            group.addChildNode(cone)
        }
        root.addChildNode(group)
    }

    // MARK: - Cloverleaf

    /// Soft cloverleaf barrel triangle — ranch-neutral painted wood, never plastic toy.
    private static func addCloverleafBarrels(on root: SCNNode) {
        if root.childNode(withName: "htCloverBarrels", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCloverBarrels"
        let p = WorldCoords3D.place(.barrelArena)
        let offsets: [(Float, Float)] = [(0, 4.5), (-4.0, -2.5), (4.0, -2.5)]
        for (i, o) in offsets.enumerated() {
            let barrel = GeometryKit3D.barrelProp(stripeIndex: i)
            barrel.position = SCNVector3(p.x + o.0, 0, p.z + o.1)
            group.addChildNode(barrel)
        }
        root.addChildNode(group)
    }

    // MARK: - Timing poles

    /// Soft electronic-timer stand-ins — wood poles with soft beam card.
    private static func addTimingPoles(on root: SCNNode) {
        if root.childNode(withName: "htBarrelTimers", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBarrelTimers"
        let p = WorldCoords3D.place(.barrelArena)
        for xSign: Float in [-1, 1] {
            let pole = GeometryKit3D.fencePost(height: 1.6, radius: 0.05)
            pole.position = SCNVector3(p.x + xSign * 2.5, 0, p.z + 7.5)
            group.addChildNode(pole)
        }
        let beam = SCNNode(geometry: SCNPlane(width: 5.0, height: 0.15))
        let mat = SCNMaterial()
        mat.lightingModel = .constant
        mat.diffuse.contents = UIColor(red: 0.9, green: 0.3, blue: 0.25, alpha: 0.45)
        mat.writesToDepthBuffer = false
        beam.geometry?.firstMaterial = mat
        beam.position = SCNVector3(p.x, 1.2, p.z + 7.5)
        beam.castsShadow = false
        group.addChildNode(beam)
        root.addChildNode(group)
    }

    // MARK: - Alley gate

    /// Soft alley / chute gate into barrel pattern.
    private static func addAlleyGate(on root: SCNNode) {
        if root.childNode(withName: "htBarrelAlley", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBarrelAlley"
        let p = WorldCoords3D.place(.barrelArena)
        let gate = GeometryKit3D.ranchGate(width: 3.0)
        gate.position = SCNVector3(p.x, 0, p.z + 9.0)
        group.addChildNode(gate)
        for xSign: Float in [-1, 1] {
            let rail = GeometryKit3D.splitRailBay(width: 3.5)
            rail.position = SCNVector3(p.x + xSign * 2.2, 0, p.z + 10.5)
            rail.eulerAngles.y = .pi / 2
            group.addChildNode(rail)
        }
        root.addChildNode(group)
    }

    // MARK: - Dirt pads

    /// Soft dry dirt pads under barrels — never pond-green.
    private static func addBarrelDirtPads(on root: SCNNode) {
        if root.childNode(withName: "htBarrelDirt", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBarrelDirt"
        let p = WorldCoords3D.place(.barrelArena)
        let mat = SCNMaterial()
        mat.lightingModel = .lambert
        mat.diffuse.contents = TextureFactory3D.arenaSand
        mat.roughness.contents = NSNumber(value: 0.95)
        let offsets: [(Float, Float)] = [(0, 4.5), (-4.0, -2.5), (4.0, -2.5), (0, 0)]
        for (i, o) in offsets.enumerated() {
            let pad = SCNNode(geometry: SCNPlane(width: 2.2, height: 2.2))
            pad.geometry?.firstMaterial = mat
            pad.eulerAngles.x = -.pi / 2
            pad.position = SCNVector3(p.x + o.0, 0.02, p.z + o.1)
            pad.castsShadow = false
            pad.name = "htBarrelPad-\(i)"
            group.addChildNode(pad)
        }
        root.addChildNode(group)
    }

    // MARK: - Flower buckets

    /// Soft flower buckets at arena corners — HT charm.
    private static func addBarrelFlowerBuckets(on root: SCNNode) {
        if root.childNode(withName: "htBarrelFlowers", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBarrelFlowers"
        let p = WorldCoords3D.place(.barrelArena)
        for i in 0..<4 {
            let a = Float(i) / 4 * .pi * 2 + 0.4
            let bucket = GeometryKit3D.ranchBucket(
                color: UIColor(red: 0.55, green: 0.35, blue: 0.22, alpha: 1)
            )
            bucket.position = SCNVector3(p.x + cos(a) * 8.0, 0, p.z + sin(a) * 8.0)
            group.addChildNode(bucket)
            let flower = GeometryKit3D.flowerTuft(scale: 0.75)
            flower.position = SCNVector3(p.x + cos(a) * 8.0, 0.35, p.z + sin(a) * 8.0)
            group.addChildNode(flower)
        }
        root.addChildNode(group)
    }

    // MARK: - Spectator rail

    /// Soft spectator rail on one side.
    private static func addSpectatorRail(on root: SCNNode) {
        if root.childNode(withName: "htBarrelSpectators", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBarrelSpectators"
        let p = WorldCoords3D.place(.barrelArena)
        for i in 0..<5 {
            let bay = GeometryKit3D.splitRailBay(width: 2.5)
            bay.position = SCNVector3(p.x - 10.0, 0, p.z - 4.0 + Float(i) * 2.5)
            bay.eulerAngles.y = .pi / 2
            group.addChildNode(bay)
        }
        let bench = GeometryKit3D.picnicBench()
        bench.position = SCNVector3(p.x - 11.5, 0, p.z)
        bench.eulerAngles.y = .pi / 2
        group.addChildNode(bench)
        root.addChildNode(group)
    }

    // MARK: - Practice barrel

    /// Soft extra practice barrel outside pattern.
    private static func addPracticeBarrel(on root: SCNNode) {
        if root.childNode(withName: "htPracticeBarrel", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPracticeBarrel"
        let p = WorldCoords3D.place(.barrelArena)
        let barrel = GeometryKit3D.barrelProp(stripeIndex: 2)
        barrel.position = SCNVector3(p.x + 9.0, 0, p.z + 6.0)
        group.addChildNode(barrel)
        root.addChildNode(group)
    }

    // MARK: - Polish

    private static func polishBarrelMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let geo = node.geometry else { return }
            let name = (node.name ?? "").lowercased()
            guard name.contains("barrel") || name.contains("clover") || name.contains("alley") else { return }
            for mat in geo.materials {
                mat.roughness.contents = NSNumber(value: 0.78)
                mat.metalness.contents = NSNumber(value: 0.05)
                if name.contains("dirt") || name.contains("pad") {
                    mat.lightingModel = .lambert
                    mat.roughness.contents = NSNumber(value: 0.95)
                }
            }
        }
    }
}
