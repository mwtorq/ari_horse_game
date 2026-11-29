import SceneKit
import UIKit

/// Soft HT SoftReinsMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReinsMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVjwBlooms(on: root)
        addVjwStems(on: root)
        addVjwLeaves(on: root)
        addVjwBees(on: root)
        addVjwDew(on: root)
        addVjwGrass(on: root)
        addVjwButterfly(on: root)
        addVjwStone(on: root)
        addVjwSoil(on: root)
        addVjwCloth(on: root)
        addVjwBase(on: root)
        addVjwShadow(on: root)
        polishSoftReinsMossCrestMaterials(on: root)
    }

    private static func addVjwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVjwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVjwBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softReinsMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVjwStems(on root: SCNNode) {
        if root.childNode(withName: "htVjwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVjwStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softReinsMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVjwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVjwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVjwLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softReinsMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVjwBees(on root: SCNNode) {
        if root.childNode(withName: "htVjwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVjwBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softReinsMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVjwDew(on root: SCNNode) {
        if root.childNode(withName: "htVjwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVjwDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softReinsMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVjwGrass(on root: SCNNode) {
        if root.childNode(withName: "htVjwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVjwGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softReinsMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVjwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVjwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVjwButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softReinsMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVjwStone(on root: SCNNode) {
        if root.childNode(withName: "htVjwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVjwStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softReinsMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVjwSoil(on root: SCNNode) {
        if root.childNode(withName: "htVjwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVjwSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softReinsMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVjwCloth(on root: SCNNode) {
        if root.childNode(withName: "htVjwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVjwCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softReinsMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVjwBase(on root: SCNNode) {
        if root.childNode(withName: "htVjwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVjwBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softReinsMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVjwShadow(on root: SCNNode) {
        if root.childNode(withName: "htVjwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVjwShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softReinsMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReinsMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
