import SceneKit
import UIKit

/// Soft HT SoftIdlerPulleyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIdlerPulleyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCCBBlooms(on: root)
        addCCBStems(on: root)
        addCCBLeaves(on: root)
        addCCBBees(on: root)
        addCCBDew(on: root)
        addCCBGrass(on: root)
        addCCBButterfly(on: root)
        addCCBStone(on: root)
        addCCBSoil(on: root)
        addCCBCloth(on: root)
        addCCBBase(on: root)
        addCCBShadow(on: root)
        polishSoftIdlerPulleyMossCrestMaterials(on: root)
    }

    private static func addCCBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCCBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softIdlerPulleyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCBStems(on root: SCNNode) {
        if root.childNode(withName: "htCCBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softIdlerPulleyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCCBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCCBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softIdlerPulleyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCCBBees(on root: SCNNode) {
        if root.childNode(withName: "htCCBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softIdlerPulleyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCBDew(on root: SCNNode) {
        if root.childNode(withName: "htCCBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softIdlerPulleyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCCBGrass(on root: SCNNode) {
        if root.childNode(withName: "htCCBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softIdlerPulleyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCCBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCCBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softIdlerPulleyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCBStone(on root: SCNNode) {
        if root.childNode(withName: "htCCBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softIdlerPulleyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCCBSoil(on root: SCNNode) {
        if root.childNode(withName: "htCCBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softIdlerPulleyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCBCloth(on root: SCNNode) {
        if root.childNode(withName: "htCCBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softIdlerPulleyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCBBase(on root: SCNNode) {
        if root.childNode(withName: "htCCBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softIdlerPulleyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCBShadow(on root: SCNNode) {
        if root.childNode(withName: "htCCBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softIdlerPulleyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIdlerPulleyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
