import SceneKit
import UIKit

/// Soft HT SoftScrollShelfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScrollShelfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJJBBlooms(on: root)
        addJJBStems(on: root)
        addJJBLeaves(on: root)
        addJJBBees(on: root)
        addJJBDew(on: root)
        addJJBGrass(on: root)
        addJJBButterfly(on: root)
        addJJBStone(on: root)
        addJJBSoil(on: root)
        addJJBCloth(on: root)
        addJJBBase(on: root)
        addJJBShadow(on: root)
        polishSoftScrollShelfBarnMossCrestMaterials(on: root)
    }

    private static func addJJBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJJBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJBBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softScrollShelfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJBStems(on root: SCNNode) {
        if root.childNode(withName: "htJJBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJBStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softScrollShelfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJJBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJJBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJBLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softScrollShelfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJJBBees(on root: SCNNode) {
        if root.childNode(withName: "htJJBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJBBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softScrollShelfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJBDew(on root: SCNNode) {
        if root.childNode(withName: "htJJBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJBDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softScrollShelfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJJBGrass(on root: SCNNode) {
        if root.childNode(withName: "htJJBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJBGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softScrollShelfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJJBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJJBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJBButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softScrollShelfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJBStone(on root: SCNNode) {
        if root.childNode(withName: "htJJBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJBStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softScrollShelfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJJBSoil(on root: SCNNode) {
        if root.childNode(withName: "htJJBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJBSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softScrollShelfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJBCloth(on root: SCNNode) {
        if root.childNode(withName: "htJJBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJBCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softScrollShelfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJBBase(on root: SCNNode) {
        if root.childNode(withName: "htJJBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJBBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softScrollShelfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJBShadow(on root: SCNNode) {
        if root.childNode(withName: "htJJBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJBShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softScrollShelfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScrollShelfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
