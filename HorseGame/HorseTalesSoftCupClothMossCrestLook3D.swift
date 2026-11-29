import SceneKit
import UIKit

/// Soft HT SoftCupClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCupClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJCRBlooms(on: root)
        addJCRStems(on: root)
        addJCRLeaves(on: root)
        addJCRBees(on: root)
        addJCRDew(on: root)
        addJCRGrass(on: root)
        addJCRButterfly(on: root)
        addJCRStone(on: root)
        addJCRSoil(on: root)
        addJCRCloth(on: root)
        addJCRBase(on: root)
        addJCRShadow(on: root)
        polishSoftCupClothMossCrestMaterials(on: root)
    }

    private static func addJCRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJCRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCRBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softCupClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCRStems(on root: SCNNode) {
        if root.childNode(withName: "htJCRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCRStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softCupClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJCRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJCRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCRLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softCupClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJCRBees(on root: SCNNode) {
        if root.childNode(withName: "htJCRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCRBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softCupClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCRDew(on root: SCNNode) {
        if root.childNode(withName: "htJCRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCRDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softCupClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJCRGrass(on root: SCNNode) {
        if root.childNode(withName: "htJCRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCRGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softCupClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJCRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJCRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCRButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softCupClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCRStone(on root: SCNNode) {
        if root.childNode(withName: "htJCRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCRStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softCupClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJCRSoil(on root: SCNNode) {
        if root.childNode(withName: "htJCRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCRSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCupClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCRCloth(on root: SCNNode) {
        if root.childNode(withName: "htJCRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCRCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCupClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCRBase(on root: SCNNode) {
        if root.childNode(withName: "htJCRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCRBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCupClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCRShadow(on root: SCNNode) {
        if root.childNode(withName: "htJCRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCRShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCupClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCupClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
