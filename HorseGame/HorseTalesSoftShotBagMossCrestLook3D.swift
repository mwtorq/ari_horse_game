import SceneKit
import UIKit

/// Soft HT SoftShotBagMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShotBagMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEUDBlooms(on: root)
        addEUDStems(on: root)
        addEUDLeaves(on: root)
        addEUDBees(on: root)
        addEUDDew(on: root)
        addEUDGrass(on: root)
        addEUDButterfly(on: root)
        addEUDStone(on: root)
        addEUDSoil(on: root)
        addEUDCloth(on: root)
        addEUDBase(on: root)
        addEUDShadow(on: root)
        polishSoftShotBagMossCrestMaterials(on: root)
    }

    private static func addEUDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEUDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUDBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softShotBagMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUDStems(on root: SCNNode) {
        if root.childNode(withName: "htEUDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUDStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softShotBagMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEUDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEUDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUDLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softShotBagMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEUDBees(on root: SCNNode) {
        if root.childNode(withName: "htEUDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUDBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softShotBagMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUDDew(on root: SCNNode) {
        if root.childNode(withName: "htEUDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUDDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softShotBagMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEUDGrass(on root: SCNNode) {
        if root.childNode(withName: "htEUDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUDGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softShotBagMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEUDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEUDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUDButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softShotBagMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUDStone(on root: SCNNode) {
        if root.childNode(withName: "htEUDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUDStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softShotBagMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEUDSoil(on root: SCNNode) {
        if root.childNode(withName: "htEUDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUDSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShotBagMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUDCloth(on root: SCNNode) {
        if root.childNode(withName: "htEUDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUDCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShotBagMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUDBase(on root: SCNNode) {
        if root.childNode(withName: "htEUDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUDBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShotBagMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUDShadow(on root: SCNNode) {
        if root.childNode(withName: "htEUDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUDShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShotBagMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShotBagMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
