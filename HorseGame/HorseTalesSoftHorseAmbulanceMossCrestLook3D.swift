import SceneKit
import UIKit

/// Soft HT SoftHorseAmbulanceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHorseAmbulanceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGJQBlooms(on: root)
        addGJQStems(on: root)
        addGJQLeaves(on: root)
        addGJQBees(on: root)
        addGJQDew(on: root)
        addGJQGrass(on: root)
        addGJQButterfly(on: root)
        addGJQStone(on: root)
        addGJQSoil(on: root)
        addGJQCloth(on: root)
        addGJQBase(on: root)
        addGJQShadow(on: root)
        polishSoftHorseAmbulanceMossCrestMaterials(on: root)
    }

    private static func addGJQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGJQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJQBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softHorseAmbulanceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJQStems(on root: SCNNode) {
        if root.childNode(withName: "htGJQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJQStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softHorseAmbulanceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGJQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGJQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJQLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softHorseAmbulanceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGJQBees(on root: SCNNode) {
        if root.childNode(withName: "htGJQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJQBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softHorseAmbulanceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJQDew(on root: SCNNode) {
        if root.childNode(withName: "htGJQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJQDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softHorseAmbulanceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGJQGrass(on root: SCNNode) {
        if root.childNode(withName: "htGJQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJQGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softHorseAmbulanceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGJQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGJQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJQButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softHorseAmbulanceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJQStone(on root: SCNNode) {
        if root.childNode(withName: "htGJQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJQStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softHorseAmbulanceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGJQSoil(on root: SCNNode) {
        if root.childNode(withName: "htGJQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJQSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHorseAmbulanceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJQCloth(on root: SCNNode) {
        if root.childNode(withName: "htGJQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJQCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHorseAmbulanceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJQBase(on root: SCNNode) {
        if root.childNode(withName: "htGJQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJQBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHorseAmbulanceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJQShadow(on root: SCNNode) {
        if root.childNode(withName: "htGJQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJQShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHorseAmbulanceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHorseAmbulanceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
