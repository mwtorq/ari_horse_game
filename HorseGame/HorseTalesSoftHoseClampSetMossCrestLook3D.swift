import SceneKit
import UIKit

/// Soft HT SoftHoseClampSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoseClampSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEHDBlooms(on: root)
        addEHDStems(on: root)
        addEHDLeaves(on: root)
        addEHDBees(on: root)
        addEHDDew(on: root)
        addEHDGrass(on: root)
        addEHDButterfly(on: root)
        addEHDStone(on: root)
        addEHDSoil(on: root)
        addEHDCloth(on: root)
        addEHDBase(on: root)
        addEHDShadow(on: root)
        polishSoftHoseClampSetMossCrestMaterials(on: root)
    }

    private static func addEHDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEHDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHDBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoseClampSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHDStems(on root: SCNNode) {
        if root.childNode(withName: "htEHDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHDStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoseClampSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEHDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEHDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHDLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoseClampSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEHDBees(on root: SCNNode) {
        if root.childNode(withName: "htEHDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHDBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoseClampSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHDDew(on root: SCNNode) {
        if root.childNode(withName: "htEHDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHDDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoseClampSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEHDGrass(on root: SCNNode) {
        if root.childNode(withName: "htEHDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHDGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoseClampSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEHDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEHDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHDButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoseClampSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHDStone(on root: SCNNode) {
        if root.childNode(withName: "htEHDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHDStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoseClampSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEHDSoil(on root: SCNNode) {
        if root.childNode(withName: "htEHDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHDSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHoseClampSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHDCloth(on root: SCNNode) {
        if root.childNode(withName: "htEHDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHDCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHoseClampSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHDBase(on root: SCNNode) {
        if root.childNode(withName: "htEHDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHDBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHoseClampSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHDShadow(on root: SCNNode) {
        if root.childNode(withName: "htEHDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHDShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHoseClampSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoseClampSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
