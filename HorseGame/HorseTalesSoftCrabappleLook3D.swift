import SceneKit
import UIKit

/// Soft HT SoftCrabapple accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrabappleLook3D {

    static func applyAll(on root: SCNNode) {
        addScbBlooms(on: root)
        addScbStems(on: root)
        addScbLeaves(on: root)
        addScbBees(on: root)
        addScbDew(on: root)
        addScbGrass(on: root)
        addScbButterfly(on: root)
        addScbStone(on: root)
        addScbSoil(on: root)
        addScbCloth(on: root)
        addScbBase(on: root)
        addScbShadow(on: root)
        polishSoftCrabappleMaterials(on: root)
    }

    private static func addScbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htScbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScbBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrabappleBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addScbStems(on root: SCNNode) {
        if root.childNode(withName: "htScbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScbStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrabappleStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addScbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htScbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScbLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrabappleLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addScbBees(on root: SCNNode) {
        if root.childNode(withName: "htScbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScbBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrabappleBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addScbDew(on root: SCNNode) {
        if root.childNode(withName: "htScbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScbDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrabappleDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addScbGrass(on root: SCNNode) {
        if root.childNode(withName: "htScbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScbGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrabappleGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addScbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htScbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScbButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrabappleButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addScbStone(on root: SCNNode) {
        if root.childNode(withName: "htScbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScbStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrabappleStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addScbSoil(on root: SCNNode) {
        if root.childNode(withName: "htScbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScbSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrabappleSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addScbCloth(on root: SCNNode) {
        if root.childNode(withName: "htScbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScbCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrabappleCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addScbBase(on root: SCNNode) {
        if root.childNode(withName: "htScbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScbBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrabappleBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addScbShadow(on root: SCNNode) {
        if root.childNode(withName: "htScbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScbShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrabappleShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrabappleMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
