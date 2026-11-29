import SceneKit
import UIKit

/// Soft HT SoftCoreDryBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoreDryBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJYBBlooms(on: root)
        addJYBStems(on: root)
        addJYBLeaves(on: root)
        addJYBBees(on: root)
        addJYBDew(on: root)
        addJYBGrass(on: root)
        addJYBButterfly(on: root)
        addJYBStone(on: root)
        addJYBSoil(on: root)
        addJYBCloth(on: root)
        addJYBBase(on: root)
        addJYBShadow(on: root)
        polishSoftCoreDryBarnMossCrestMaterials(on: root)
    }

    private static func addJYBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJYBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoreDryBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYBStems(on root: SCNNode) {
        if root.childNode(withName: "htJYBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoreDryBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJYBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJYBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoreDryBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJYBBees(on root: SCNNode) {
        if root.childNode(withName: "htJYBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoreDryBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYBDew(on root: SCNNode) {
        if root.childNode(withName: "htJYBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoreDryBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJYBGrass(on root: SCNNode) {
        if root.childNode(withName: "htJYBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoreDryBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJYBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJYBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoreDryBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYBStone(on root: SCNNode) {
        if root.childNode(withName: "htJYBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoreDryBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJYBSoil(on root: SCNNode) {
        if root.childNode(withName: "htJYBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCoreDryBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYBCloth(on root: SCNNode) {
        if root.childNode(withName: "htJYBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCoreDryBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYBBase(on root: SCNNode) {
        if root.childNode(withName: "htJYBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCoreDryBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYBShadow(on root: SCNNode) {
        if root.childNode(withName: "htJYBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCoreDryBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoreDryBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
