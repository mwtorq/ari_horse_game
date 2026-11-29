import SceneKit
import UIKit

/// Soft HT SoftNewEnglandAsterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNewEnglandAsterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQhwBlooms(on: root)
        addQhwStems(on: root)
        addQhwLeaves(on: root)
        addQhwBees(on: root)
        addQhwDew(on: root)
        addQhwGrass(on: root)
        addQhwButterfly(on: root)
        addQhwStone(on: root)
        addQhwSoil(on: root)
        addQhwCloth(on: root)
        addQhwBase(on: root)
        addQhwShadow(on: root)
        polishSoftNewEnglandAsterMossCrestMaterials(on: root)
    }

    private static func addQhwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQhwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQhwBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softNewEnglandAsterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQhwStems(on root: SCNNode) {
        if root.childNode(withName: "htQhwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQhwStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softNewEnglandAsterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQhwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQhwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQhwLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softNewEnglandAsterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQhwBees(on root: SCNNode) {
        if root.childNode(withName: "htQhwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQhwBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softNewEnglandAsterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQhwDew(on root: SCNNode) {
        if root.childNode(withName: "htQhwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQhwDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softNewEnglandAsterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQhwGrass(on root: SCNNode) {
        if root.childNode(withName: "htQhwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQhwGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softNewEnglandAsterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQhwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQhwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQhwButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softNewEnglandAsterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQhwStone(on root: SCNNode) {
        if root.childNode(withName: "htQhwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQhwStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softNewEnglandAsterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQhwSoil(on root: SCNNode) {
        if root.childNode(withName: "htQhwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQhwSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNewEnglandAsterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQhwCloth(on root: SCNNode) {
        if root.childNode(withName: "htQhwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQhwCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNewEnglandAsterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQhwBase(on root: SCNNode) {
        if root.childNode(withName: "htQhwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQhwBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNewEnglandAsterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQhwShadow(on root: SCNNode) {
        if root.childNode(withName: "htQhwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQhwShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNewEnglandAsterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNewEnglandAsterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
