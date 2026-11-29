import SceneKit
import UIKit

/// Soft HT SoftCrestClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrestClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJVDBlooms(on: root)
        addJVDStems(on: root)
        addJVDLeaves(on: root)
        addJVDBees(on: root)
        addJVDDew(on: root)
        addJVDGrass(on: root)
        addJVDButterfly(on: root)
        addJVDStone(on: root)
        addJVDSoil(on: root)
        addJVDCloth(on: root)
        addJVDBase(on: root)
        addJVDShadow(on: root)
        polishSoftCrestClothMossCrestMaterials(on: root)
    }

    private static func addJVDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJVDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVDBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrestClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVDStems(on root: SCNNode) {
        if root.childNode(withName: "htJVDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVDStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrestClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJVDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJVDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVDLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrestClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJVDBees(on root: SCNNode) {
        if root.childNode(withName: "htJVDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVDBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrestClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVDDew(on root: SCNNode) {
        if root.childNode(withName: "htJVDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVDDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrestClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJVDGrass(on root: SCNNode) {
        if root.childNode(withName: "htJVDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVDGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrestClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJVDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJVDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVDButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrestClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVDStone(on root: SCNNode) {
        if root.childNode(withName: "htJVDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVDStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrestClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJVDSoil(on root: SCNNode) {
        if root.childNode(withName: "htJVDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVDSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCrestClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVDCloth(on root: SCNNode) {
        if root.childNode(withName: "htJVDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVDCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCrestClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVDBase(on root: SCNNode) {
        if root.childNode(withName: "htJVDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVDBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCrestClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVDShadow(on root: SCNNode) {
        if root.childNode(withName: "htJVDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVDShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCrestClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrestClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
