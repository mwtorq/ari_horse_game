import SceneKit
import UIKit

/// Soft HT SoftLaurelSizeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLaurelSizeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJEBBlooms(on: root)
        addJEBStems(on: root)
        addJEBLeaves(on: root)
        addJEBBees(on: root)
        addJEBDew(on: root)
        addJEBGrass(on: root)
        addJEBButterfly(on: root)
        addJEBStone(on: root)
        addJEBSoil(on: root)
        addJEBCloth(on: root)
        addJEBBase(on: root)
        addJEBShadow(on: root)
        polishSoftLaurelSizeBarnMossCrestMaterials(on: root)
    }

    private static func addJEBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJEBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEBBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softLaurelSizeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEBStems(on root: SCNNode) {
        if root.childNode(withName: "htJEBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEBStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softLaurelSizeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJEBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJEBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEBLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softLaurelSizeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJEBBees(on root: SCNNode) {
        if root.childNode(withName: "htJEBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEBBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softLaurelSizeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEBDew(on root: SCNNode) {
        if root.childNode(withName: "htJEBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEBDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softLaurelSizeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJEBGrass(on root: SCNNode) {
        if root.childNode(withName: "htJEBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEBGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softLaurelSizeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJEBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJEBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEBButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softLaurelSizeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEBStone(on root: SCNNode) {
        if root.childNode(withName: "htJEBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEBStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softLaurelSizeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJEBSoil(on root: SCNNode) {
        if root.childNode(withName: "htJEBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEBSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLaurelSizeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEBCloth(on root: SCNNode) {
        if root.childNode(withName: "htJEBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEBCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLaurelSizeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEBBase(on root: SCNNode) {
        if root.childNode(withName: "htJEBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEBBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLaurelSizeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEBShadow(on root: SCNNode) {
        if root.childNode(withName: "htJEBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEBShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLaurelSizeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLaurelSizeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
