import SceneKit
import UIKit

/// Soft HT SoftReinRopeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReinRopeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHUDBlooms(on: root)
        addHUDStems(on: root)
        addHUDLeaves(on: root)
        addHUDBees(on: root)
        addHUDDew(on: root)
        addHUDGrass(on: root)
        addHUDButterfly(on: root)
        addHUDStone(on: root)
        addHUDSoil(on: root)
        addHUDCloth(on: root)
        addHUDBase(on: root)
        addHUDShadow(on: root)
        polishSoftReinRopeMossCrestMaterials(on: root)
    }

    private static func addHUDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHUDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUDBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softReinRopeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUDStems(on root: SCNNode) {
        if root.childNode(withName: "htHUDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUDStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softReinRopeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHUDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHUDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUDLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softReinRopeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHUDBees(on root: SCNNode) {
        if root.childNode(withName: "htHUDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUDBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softReinRopeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUDDew(on root: SCNNode) {
        if root.childNode(withName: "htHUDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUDDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softReinRopeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHUDGrass(on root: SCNNode) {
        if root.childNode(withName: "htHUDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUDGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softReinRopeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHUDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHUDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUDButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softReinRopeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUDStone(on root: SCNNode) {
        if root.childNode(withName: "htHUDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUDStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softReinRopeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHUDSoil(on root: SCNNode) {
        if root.childNode(withName: "htHUDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUDSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softReinRopeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUDCloth(on root: SCNNode) {
        if root.childNode(withName: "htHUDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUDCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softReinRopeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUDBase(on root: SCNNode) {
        if root.childNode(withName: "htHUDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUDBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softReinRopeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUDShadow(on root: SCNNode) {
        if root.childNode(withName: "htHUDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUDShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softReinRopeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReinRopeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
