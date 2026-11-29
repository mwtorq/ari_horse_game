import SceneKit
import UIKit

/// Soft HT SoftTackShopSpurMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackShopSpurMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHATBlooms(on: root)
        addHATStems(on: root)
        addHATLeaves(on: root)
        addHATBees(on: root)
        addHATDew(on: root)
        addHATGrass(on: root)
        addHATButterfly(on: root)
        addHATStone(on: root)
        addHATSoil(on: root)
        addHATCloth(on: root)
        addHATBase(on: root)
        addHATShadow(on: root)
        polishSoftTackShopSpurMossCrestMaterials(on: root)
    }

    private static func addHATBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHATBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHATBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackShopSpurMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHATStems(on root: SCNNode) {
        if root.childNode(withName: "htHATStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHATStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackShopSpurMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHATLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHATLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHATLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackShopSpurMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHATBees(on root: SCNNode) {
        if root.childNode(withName: "htHATBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHATBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackShopSpurMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHATDew(on root: SCNNode) {
        if root.childNode(withName: "htHATDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHATDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackShopSpurMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHATGrass(on root: SCNNode) {
        if root.childNode(withName: "htHATGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHATGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackShopSpurMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHATButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHATButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHATButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackShopSpurMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHATStone(on root: SCNNode) {
        if root.childNode(withName: "htHATStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHATStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackShopSpurMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHATSoil(on root: SCNNode) {
        if root.childNode(withName: "htHATSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHATSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTackShopSpurMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHATCloth(on root: SCNNode) {
        if root.childNode(withName: "htHATCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHATCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTackShopSpurMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHATBase(on root: SCNNode) {
        if root.childNode(withName: "htHATBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHATBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTackShopSpurMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHATShadow(on root: SCNNode) {
        if root.childNode(withName: "htHATShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHATShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTackShopSpurMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackShopSpurMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
