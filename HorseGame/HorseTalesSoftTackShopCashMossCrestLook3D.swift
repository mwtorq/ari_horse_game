import SceneKit
import UIKit

/// Soft HT SoftTackShopCashMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackShopCashMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHBJBlooms(on: root)
        addHBJStems(on: root)
        addHBJLeaves(on: root)
        addHBJBees(on: root)
        addHBJDew(on: root)
        addHBJGrass(on: root)
        addHBJButterfly(on: root)
        addHBJStone(on: root)
        addHBJSoil(on: root)
        addHBJCloth(on: root)
        addHBJBase(on: root)
        addHBJShadow(on: root)
        polishSoftTackShopCashMossCrestMaterials(on: root)
    }

    private static func addHBJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHBJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackShopCashMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBJStems(on root: SCNNode) {
        if root.childNode(withName: "htHBJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackShopCashMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHBJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHBJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackShopCashMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHBJBees(on root: SCNNode) {
        if root.childNode(withName: "htHBJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackShopCashMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBJDew(on root: SCNNode) {
        if root.childNode(withName: "htHBJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackShopCashMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHBJGrass(on root: SCNNode) {
        if root.childNode(withName: "htHBJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackShopCashMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHBJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHBJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackShopCashMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBJStone(on root: SCNNode) {
        if root.childNode(withName: "htHBJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackShopCashMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHBJSoil(on root: SCNNode) {
        if root.childNode(withName: "htHBJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTackShopCashMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBJCloth(on root: SCNNode) {
        if root.childNode(withName: "htHBJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTackShopCashMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBJBase(on root: SCNNode) {
        if root.childNode(withName: "htHBJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTackShopCashMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBJShadow(on root: SCNNode) {
        if root.childNode(withName: "htHBJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTackShopCashMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackShopCashMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
