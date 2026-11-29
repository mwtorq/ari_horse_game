import SceneKit
import UIKit

/// Soft HT SoftOxygenBottleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOxygenBottleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEXKBlooms(on: root)
        addEXKStems(on: root)
        addEXKLeaves(on: root)
        addEXKBees(on: root)
        addEXKDew(on: root)
        addEXKGrass(on: root)
        addEXKButterfly(on: root)
        addEXKStone(on: root)
        addEXKSoil(on: root)
        addEXKCloth(on: root)
        addEXKBase(on: root)
        addEXKShadow(on: root)
        polishSoftOxygenBottleMossCrestMaterials(on: root)
    }

    private static func addEXKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEXKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXKBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softOxygenBottleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXKStems(on root: SCNNode) {
        if root.childNode(withName: "htEXKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXKStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softOxygenBottleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEXKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEXKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXKLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softOxygenBottleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEXKBees(on root: SCNNode) {
        if root.childNode(withName: "htEXKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXKBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softOxygenBottleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXKDew(on root: SCNNode) {
        if root.childNode(withName: "htEXKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXKDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softOxygenBottleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEXKGrass(on root: SCNNode) {
        if root.childNode(withName: "htEXKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXKGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softOxygenBottleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEXKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEXKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXKButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softOxygenBottleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXKStone(on root: SCNNode) {
        if root.childNode(withName: "htEXKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXKStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softOxygenBottleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEXKSoil(on root: SCNNode) {
        if root.childNode(withName: "htEXKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXKSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softOxygenBottleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXKCloth(on root: SCNNode) {
        if root.childNode(withName: "htEXKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXKCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softOxygenBottleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXKBase(on root: SCNNode) {
        if root.childNode(withName: "htEXKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXKBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softOxygenBottleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXKShadow(on root: SCNNode) {
        if root.childNode(withName: "htEXKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXKShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softOxygenBottleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOxygenBottleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
