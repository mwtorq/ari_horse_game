import SceneKit
import UIKit

/// Soft HT SoftRollClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRollClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJSRBlooms(on: root)
        addJSRStems(on: root)
        addJSRLeaves(on: root)
        addJSRBees(on: root)
        addJSRDew(on: root)
        addJSRGrass(on: root)
        addJSRButterfly(on: root)
        addJSRStone(on: root)
        addJSRSoil(on: root)
        addJSRCloth(on: root)
        addJSRBase(on: root)
        addJSRShadow(on: root)
        polishSoftRollClothMossCrestMaterials(on: root)
    }

    private static func addJSRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJSRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSRBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softRollClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSRStems(on root: SCNNode) {
        if root.childNode(withName: "htJSRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSRStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softRollClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJSRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJSRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSRLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softRollClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJSRBees(on root: SCNNode) {
        if root.childNode(withName: "htJSRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSRBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softRollClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSRDew(on root: SCNNode) {
        if root.childNode(withName: "htJSRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSRDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softRollClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJSRGrass(on root: SCNNode) {
        if root.childNode(withName: "htJSRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSRGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softRollClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJSRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJSRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSRButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softRollClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSRStone(on root: SCNNode) {
        if root.childNode(withName: "htJSRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSRStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softRollClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJSRSoil(on root: SCNNode) {
        if root.childNode(withName: "htJSRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSRSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRollClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSRCloth(on root: SCNNode) {
        if root.childNode(withName: "htJSRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSRCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRollClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSRBase(on root: SCNNode) {
        if root.childNode(withName: "htJSRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSRBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRollClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSRShadow(on root: SCNNode) {
        if root.childNode(withName: "htJSRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSRShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRollClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRollClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
