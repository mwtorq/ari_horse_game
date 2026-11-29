import SceneKit
import UIKit

/// Soft HT SoftCirqueMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCirqueMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUkwBlooms(on: root)
        addUkwStems(on: root)
        addUkwLeaves(on: root)
        addUkwBees(on: root)
        addUkwDew(on: root)
        addUkwGrass(on: root)
        addUkwButterfly(on: root)
        addUkwStone(on: root)
        addUkwSoil(on: root)
        addUkwCloth(on: root)
        addUkwBase(on: root)
        addUkwShadow(on: root)
        polishSoftCirqueMossCrestMaterials(on: root)
    }

    private static func addUkwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUkwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUkwBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCirqueMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUkwStems(on root: SCNNode) {
        if root.childNode(withName: "htUkwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUkwStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCirqueMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUkwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUkwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUkwLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCirqueMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUkwBees(on root: SCNNode) {
        if root.childNode(withName: "htUkwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUkwBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCirqueMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUkwDew(on root: SCNNode) {
        if root.childNode(withName: "htUkwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUkwDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCirqueMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUkwGrass(on root: SCNNode) {
        if root.childNode(withName: "htUkwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUkwGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCirqueMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUkwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUkwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUkwButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCirqueMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUkwStone(on root: SCNNode) {
        if root.childNode(withName: "htUkwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUkwStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCirqueMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUkwSoil(on root: SCNNode) {
        if root.childNode(withName: "htUkwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUkwSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCirqueMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUkwCloth(on root: SCNNode) {
        if root.childNode(withName: "htUkwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUkwCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCirqueMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUkwBase(on root: SCNNode) {
        if root.childNode(withName: "htUkwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUkwBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCirqueMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUkwShadow(on root: SCNNode) {
        if root.childNode(withName: "htUkwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUkwShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCirqueMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCirqueMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
