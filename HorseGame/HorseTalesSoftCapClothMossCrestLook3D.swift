import SceneKit
import UIKit

/// Soft HT SoftCapClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCapClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJWJBlooms(on: root)
        addJWJStems(on: root)
        addJWJLeaves(on: root)
        addJWJBees(on: root)
        addJWJDew(on: root)
        addJWJGrass(on: root)
        addJWJButterfly(on: root)
        addJWJStone(on: root)
        addJWJSoil(on: root)
        addJWJCloth(on: root)
        addJWJBase(on: root)
        addJWJShadow(on: root)
        polishSoftCapClothMossCrestMaterials(on: root)
    }

    private static func addJWJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJWJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWJBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softCapClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWJStems(on root: SCNNode) {
        if root.childNode(withName: "htJWJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWJStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softCapClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJWJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJWJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWJLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softCapClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJWJBees(on root: SCNNode) {
        if root.childNode(withName: "htJWJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWJBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softCapClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWJDew(on root: SCNNode) {
        if root.childNode(withName: "htJWJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWJDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softCapClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJWJGrass(on root: SCNNode) {
        if root.childNode(withName: "htJWJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWJGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softCapClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJWJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJWJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWJButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softCapClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWJStone(on root: SCNNode) {
        if root.childNode(withName: "htJWJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWJStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softCapClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJWJSoil(on root: SCNNode) {
        if root.childNode(withName: "htJWJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWJSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCapClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWJCloth(on root: SCNNode) {
        if root.childNode(withName: "htJWJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWJCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCapClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWJBase(on root: SCNNode) {
        if root.childNode(withName: "htJWJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWJBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCapClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWJShadow(on root: SCNNode) {
        if root.childNode(withName: "htJWJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWJShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCapClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCapClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
