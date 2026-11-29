import SceneKit
import UIKit

/// Soft HT SoftTackShopPickMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackShopPickMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHBDBlooms(on: root)
        addHBDStems(on: root)
        addHBDLeaves(on: root)
        addHBDBees(on: root)
        addHBDDew(on: root)
        addHBDGrass(on: root)
        addHBDButterfly(on: root)
        addHBDStone(on: root)
        addHBDSoil(on: root)
        addHBDCloth(on: root)
        addHBDBase(on: root)
        addHBDShadow(on: root)
        polishSoftTackShopPickMossCrestMaterials(on: root)
    }

    private static func addHBDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHBDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBDBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackShopPickMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBDStems(on root: SCNNode) {
        if root.childNode(withName: "htHBDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBDStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackShopPickMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHBDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHBDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBDLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackShopPickMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHBDBees(on root: SCNNode) {
        if root.childNode(withName: "htHBDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBDBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackShopPickMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBDDew(on root: SCNNode) {
        if root.childNode(withName: "htHBDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBDDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackShopPickMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHBDGrass(on root: SCNNode) {
        if root.childNode(withName: "htHBDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBDGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackShopPickMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHBDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHBDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBDButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackShopPickMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBDStone(on root: SCNNode) {
        if root.childNode(withName: "htHBDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBDStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackShopPickMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHBDSoil(on root: SCNNode) {
        if root.childNode(withName: "htHBDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBDSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTackShopPickMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBDCloth(on root: SCNNode) {
        if root.childNode(withName: "htHBDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBDCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTackShopPickMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBDBase(on root: SCNNode) {
        if root.childNode(withName: "htHBDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBDBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTackShopPickMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBDShadow(on root: SCNNode) {
        if root.childNode(withName: "htHBDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBDShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTackShopPickMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackShopPickMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
