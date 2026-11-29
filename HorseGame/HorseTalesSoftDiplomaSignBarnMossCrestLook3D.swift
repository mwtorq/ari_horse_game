import SceneKit
import UIKit

/// Soft HT SoftDiplomaSignBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDiplomaSignBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJOBBlooms(on: root)
        addJOBStems(on: root)
        addJOBLeaves(on: root)
        addJOBBees(on: root)
        addJOBDew(on: root)
        addJOBGrass(on: root)
        addJOBButterfly(on: root)
        addJOBStone(on: root)
        addJOBSoil(on: root)
        addJOBCloth(on: root)
        addJOBBase(on: root)
        addJOBShadow(on: root)
        polishSoftDiplomaSignBarnMossCrestMaterials(on: root)
    }

    private static func addJOBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJOBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOBBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softDiplomaSignBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOBStems(on root: SCNNode) {
        if root.childNode(withName: "htJOBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOBStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softDiplomaSignBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJOBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJOBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOBLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softDiplomaSignBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJOBBees(on root: SCNNode) {
        if root.childNode(withName: "htJOBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOBBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softDiplomaSignBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOBDew(on root: SCNNode) {
        if root.childNode(withName: "htJOBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOBDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softDiplomaSignBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJOBGrass(on root: SCNNode) {
        if root.childNode(withName: "htJOBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOBGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softDiplomaSignBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJOBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJOBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOBButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softDiplomaSignBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOBStone(on root: SCNNode) {
        if root.childNode(withName: "htJOBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOBStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softDiplomaSignBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJOBSoil(on root: SCNNode) {
        if root.childNode(withName: "htJOBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOBSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softDiplomaSignBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOBCloth(on root: SCNNode) {
        if root.childNode(withName: "htJOBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOBCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softDiplomaSignBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOBBase(on root: SCNNode) {
        if root.childNode(withName: "htJOBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOBBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softDiplomaSignBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOBShadow(on root: SCNNode) {
        if root.childNode(withName: "htJOBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOBShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softDiplomaSignBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDiplomaSignBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
