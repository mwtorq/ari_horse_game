import SceneKit
import UIKit

/// Soft HT SoftGoatHarnessMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGoatHarnessMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBZKBlooms(on: root)
        addBZKStems(on: root)
        addBZKLeaves(on: root)
        addBZKBees(on: root)
        addBZKDew(on: root)
        addBZKGrass(on: root)
        addBZKButterfly(on: root)
        addBZKStone(on: root)
        addBZKSoil(on: root)
        addBZKCloth(on: root)
        addBZKBase(on: root)
        addBZKShadow(on: root)
        polishSoftGoatHarnessMossCrestMaterials(on: root)
    }

    private static func addBZKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBZKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZKBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGoatHarnessMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZKStems(on root: SCNNode) {
        if root.childNode(withName: "htBZKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZKStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGoatHarnessMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBZKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBZKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZKLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGoatHarnessMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBZKBees(on root: SCNNode) {
        if root.childNode(withName: "htBZKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZKBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGoatHarnessMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZKDew(on root: SCNNode) {
        if root.childNode(withName: "htBZKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZKDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGoatHarnessMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBZKGrass(on root: SCNNode) {
        if root.childNode(withName: "htBZKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZKGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGoatHarnessMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBZKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBZKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZKButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGoatHarnessMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZKStone(on root: SCNNode) {
        if root.childNode(withName: "htBZKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZKStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGoatHarnessMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBZKSoil(on root: SCNNode) {
        if root.childNode(withName: "htBZKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZKSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGoatHarnessMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZKCloth(on root: SCNNode) {
        if root.childNode(withName: "htBZKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZKCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGoatHarnessMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZKBase(on root: SCNNode) {
        if root.childNode(withName: "htBZKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZKBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGoatHarnessMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZKShadow(on root: SCNNode) {
        if root.childNode(withName: "htBZKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZKShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGoatHarnessMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGoatHarnessMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
