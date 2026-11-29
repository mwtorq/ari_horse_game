import SceneKit
import UIKit

/// Soft HT SoftCarpenterBeeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCarpenterBeeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAhwBlooms(on: root)
        addAhwStems(on: root)
        addAhwLeaves(on: root)
        addAhwBees(on: root)
        addAhwDew(on: root)
        addAhwGrass(on: root)
        addAhwButterfly(on: root)
        addAhwStone(on: root)
        addAhwSoil(on: root)
        addAhwCloth(on: root)
        addAhwBase(on: root)
        addAhwShadow(on: root)
        polishSoftCarpenterBeeMossCrestMaterials(on: root)
    }

    private static func addAhwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAhwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhwBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCarpenterBeeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAhwStems(on root: SCNNode) {
        if root.childNode(withName: "htAhwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhwStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCarpenterBeeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAhwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAhwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhwLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCarpenterBeeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAhwBees(on root: SCNNode) {
        if root.childNode(withName: "htAhwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhwBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCarpenterBeeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAhwDew(on root: SCNNode) {
        if root.childNode(withName: "htAhwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhwDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCarpenterBeeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAhwGrass(on root: SCNNode) {
        if root.childNode(withName: "htAhwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhwGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCarpenterBeeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAhwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAhwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhwButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCarpenterBeeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAhwStone(on root: SCNNode) {
        if root.childNode(withName: "htAhwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhwStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCarpenterBeeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAhwSoil(on root: SCNNode) {
        if root.childNode(withName: "htAhwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhwSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCarpenterBeeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAhwCloth(on root: SCNNode) {
        if root.childNode(withName: "htAhwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhwCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCarpenterBeeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAhwBase(on root: SCNNode) {
        if root.childNode(withName: "htAhwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhwBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCarpenterBeeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAhwShadow(on root: SCNNode) {
        if root.childNode(withName: "htAhwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhwShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCarpenterBeeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCarpenterBeeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
