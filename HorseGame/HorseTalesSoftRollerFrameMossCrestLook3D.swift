import SceneKit
import UIKit

/// Soft HT SoftRollerFrameMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRollerFrameMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDHKBlooms(on: root)
        addDHKStems(on: root)
        addDHKLeaves(on: root)
        addDHKBees(on: root)
        addDHKDew(on: root)
        addDHKGrass(on: root)
        addDHKButterfly(on: root)
        addDHKStone(on: root)
        addDHKSoil(on: root)
        addDHKCloth(on: root)
        addDHKBase(on: root)
        addDHKShadow(on: root)
        polishSoftRollerFrameMossCrestMaterials(on: root)
    }

    private static func addDHKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDHKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHKBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softRollerFrameMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHKStems(on root: SCNNode) {
        if root.childNode(withName: "htDHKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHKStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softRollerFrameMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDHKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDHKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHKLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softRollerFrameMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDHKBees(on root: SCNNode) {
        if root.childNode(withName: "htDHKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHKBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softRollerFrameMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHKDew(on root: SCNNode) {
        if root.childNode(withName: "htDHKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHKDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softRollerFrameMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDHKGrass(on root: SCNNode) {
        if root.childNode(withName: "htDHKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHKGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softRollerFrameMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDHKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDHKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHKButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softRollerFrameMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHKStone(on root: SCNNode) {
        if root.childNode(withName: "htDHKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHKStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softRollerFrameMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDHKSoil(on root: SCNNode) {
        if root.childNode(withName: "htDHKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHKSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRollerFrameMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHKCloth(on root: SCNNode) {
        if root.childNode(withName: "htDHKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHKCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRollerFrameMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHKBase(on root: SCNNode) {
        if root.childNode(withName: "htDHKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHKBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRollerFrameMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHKShadow(on root: SCNNode) {
        if root.childNode(withName: "htDHKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHKShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRollerFrameMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRollerFrameMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
