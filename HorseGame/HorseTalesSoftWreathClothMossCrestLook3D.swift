import SceneKit
import UIKit

/// Soft HT SoftWreathClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWreathClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJFDBlooms(on: root)
        addJFDStems(on: root)
        addJFDLeaves(on: root)
        addJFDBees(on: root)
        addJFDDew(on: root)
        addJFDGrass(on: root)
        addJFDButterfly(on: root)
        addJFDStone(on: root)
        addJFDSoil(on: root)
        addJFDCloth(on: root)
        addJFDBase(on: root)
        addJFDShadow(on: root)
        polishSoftWreathClothMossCrestMaterials(on: root)
    }

    private static func addJFDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJFDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFDBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softWreathClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFDStems(on root: SCNNode) {
        if root.childNode(withName: "htJFDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFDStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softWreathClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJFDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJFDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFDLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softWreathClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJFDBees(on root: SCNNode) {
        if root.childNode(withName: "htJFDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFDBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softWreathClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFDDew(on root: SCNNode) {
        if root.childNode(withName: "htJFDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFDDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softWreathClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJFDGrass(on root: SCNNode) {
        if root.childNode(withName: "htJFDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFDGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softWreathClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJFDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJFDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFDButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softWreathClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFDStone(on root: SCNNode) {
        if root.childNode(withName: "htJFDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFDStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softWreathClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJFDSoil(on root: SCNNode) {
        if root.childNode(withName: "htJFDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFDSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWreathClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFDCloth(on root: SCNNode) {
        if root.childNode(withName: "htJFDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFDCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWreathClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFDBase(on root: SCNNode) {
        if root.childNode(withName: "htJFDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFDBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWreathClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFDShadow(on root: SCNNode) {
        if root.childNode(withName: "htJFDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFDShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWreathClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWreathClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
