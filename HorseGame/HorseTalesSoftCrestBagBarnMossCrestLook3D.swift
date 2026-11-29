import SceneKit
import UIKit

/// Soft HT SoftCrestBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrestBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJVBBlooms(on: root)
        addJVBStems(on: root)
        addJVBLeaves(on: root)
        addJVBBees(on: root)
        addJVBDew(on: root)
        addJVBGrass(on: root)
        addJVBButterfly(on: root)
        addJVBStone(on: root)
        addJVBSoil(on: root)
        addJVBCloth(on: root)
        addJVBBase(on: root)
        addJVBShadow(on: root)
        polishSoftCrestBagBarnMossCrestMaterials(on: root)
    }

    private static func addJVBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJVBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVBBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrestBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVBStems(on root: SCNNode) {
        if root.childNode(withName: "htJVBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVBStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrestBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJVBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJVBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVBLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrestBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJVBBees(on root: SCNNode) {
        if root.childNode(withName: "htJVBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVBBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrestBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVBDew(on root: SCNNode) {
        if root.childNode(withName: "htJVBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVBDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrestBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJVBGrass(on root: SCNNode) {
        if root.childNode(withName: "htJVBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVBGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrestBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJVBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJVBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVBButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrestBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVBStone(on root: SCNNode) {
        if root.childNode(withName: "htJVBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVBStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrestBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJVBSoil(on root: SCNNode) {
        if root.childNode(withName: "htJVBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVBSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCrestBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVBCloth(on root: SCNNode) {
        if root.childNode(withName: "htJVBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVBCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCrestBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVBBase(on root: SCNNode) {
        if root.childNode(withName: "htJVBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVBBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCrestBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVBShadow(on root: SCNNode) {
        if root.childNode(withName: "htJVBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVBShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCrestBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrestBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
