import SceneKit
import UIKit

/// Soft HT beach boathouse accents — shed, skiff, oars, dock piles, life rings, rope coils.
/// Sibling post-build only; complements BeachLook without densify ownership.
enum HorseTalesBoathouseLook3D {

    static func applyAll(on root: SCNNode) {
        addBoatShed(on: root)
        addSkiff(on: root)
        addOarRack(on: root)
        addDockPiles(on: root)
        addLifeRings(on: root)
        addRopeCoils(on: root)
        addBoatRamp(on: root)
        addNetDrying(on: root)
        polishBoathouseMaterials(on: root)
    }

    // MARK: - Shed

    /// Soft beach boat shed.
    private static func addBoatShed(on root: SCNNode) {
        if root.childNode(withName: "htBoatShed", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBoatShed"
        let p = WorldCoords3D.place(.beach)
        let shed = GeometryKit3D.boatShed()
        shed.position = SCNVector3(p.x - 6.0, 0, p.z + 4.0)
        group.addChildNode(shed)
        root.addChildNode(group)
    }

    // MARK: - Skiff

    /// Soft beached skiff.
    private static func addSkiff(on root: SCNNode) {
        if root.childNode(withName: "htSkiff", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSkiff"
        let p = WorldCoords3D.place(.beach)
        let skiff = GeometryKit3D.beachSkiff()
        skiff.position = SCNVector3(p.x - 3.0, 0.1, p.z + 2.0)
        skiff.eulerAngles.y = 0.4
        group.addChildNode(skiff)
        root.addChildNode(group)
    }

    // MARK: - Oars

    /// Soft oar rack.
    private static func addOarRack(on root: SCNNode) {
        if root.childNode(withName: "htOarRack", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htOarRack"
        let p = WorldCoords3D.place(.beach)
        let rack = GeometryKit3D.oarRack()
        rack.position = SCNVector3(p.x - 7.5, 0, p.z + 3.5)
        group.addChildNode(rack)
        root.addChildNode(group)
    }

    // MARK: - Dock piles

    /// Soft dock piles in shallows.
    private static func addDockPiles(on root: SCNNode) {
        if root.childNode(withName: "htDockPiles", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htDockPiles"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let pile = GeometryKit3D.dockPile()
            pile.position = SCNVector3(p.x - 1.0 + Float(i) * 1.5, 0, p.z - 2.0)
            group.addChildNode(pile)
        }
        root.addChildNode(group)
    }

    // MARK: - Life rings

    /// Soft life rings on shed wall.
    private static func addLifeRings(on root: SCNNode) {
        if root.childNode(withName: "htLifeRings", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htLifeRings"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let ring = GeometryKit3D.lifeRing()
            ring.position = SCNVector3(p.x - 5.0 + Float(i) * 1.2, 1.5, p.z + 5.2)
            group.addChildNode(ring)
        }
        root.addChildNode(group)
    }

    // MARK: - Rope coils

    /// Soft rope coils on dock.
    private static func addRopeCoils(on root: SCNNode) {
        if root.childNode(withName: "htBoatRopes", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBoatRopes"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let coil = GeometryKit3D.ropeCoil()
            coil.position = SCNVector3(p.x - 4.5 + Float(i) * 0.8, 0.05, p.z + 1.0)
            group.addChildNode(coil)
        }
        root.addChildNode(group)
    }

    // MARK: - Ramp

    /// Soft boat launch ramp.
    private static func addBoatRamp(on root: SCNNode) {
        if root.childNode(withName: "htBoatRamp", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBoatRamp"
        let p = WorldCoords3D.place(.beach)
        let ramp = GeometryKit3D.iceLoadRamp()
        ramp.position = SCNVector3(p.x - 2.0, 0, p.z + 0.5)
        ramp.eulerAngles.y = 0.2
        group.addChildNode(ramp)
        root.addChildNode(group)
    }

    // MARK: - Net drying

    /// Soft fishing-net drying rack.
    private static func addNetDrying(on root: SCNNode) {
        if root.childNode(withName: "htNetDrying", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htNetDrying"
        let p = WorldCoords3D.place(.beach)
        let net = GeometryKit3D.netDryingRack()
        net.position = SCNVector3(p.x - 8.0, 0, p.z + 2.0)
        group.addChildNode(net)
        root.addChildNode(group)
    }

    // MARK: - Polish

    /// Soft weathered wood + rope — beach ranch neutrals.
    private static func polishBoathouseMaterials(on root: SCNNode) {
        let names = [
            "htBoatShed", "htSkiff", "htOarRack", "htDockPiles",
            "htLifeRings", "htBoatRopes", "htBoatRamp", "htNetDrying",
        ]
        for name in names {
            guard let node = root.childNode(withName: name, recursively: false) else { continue }
            node.enumerateChildNodes { child, _ in
                guard let geo = child.geometry else { return }
                for mat in geo.materials {
                    let n = (child.name ?? "").lowercased()
                    if n.contains("rope") || n.contains("net") {
                        mat.roughness.contents = NSNumber(value: 0.9)
                        mat.metalness.contents = NSNumber(value: 0.0)
                    } else if n.contains("ring") || n.contains("life") {
                        mat.roughness.contents = NSNumber(value: 0.75)
                        mat.metalness.contents = NSNumber(value: 0.05)
                    } else {
                        mat.roughness.contents = NSNumber(value: 0.9)
                        mat.metalness.contents = NSNumber(value: 0.02)
                    }
                }
            }
        }
    }
}
