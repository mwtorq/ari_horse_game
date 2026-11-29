import SceneKit
import UIKit

/// Soft HT SoftRoundPenBarrelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRoundPenBarrelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHCDBlooms(on: root)
        addHCDStems(on: root)
        addHCDLeaves(on: root)
        addHCDBees(on: root)
        addHCDDew(on: root)
        addHCDGrass(on: root)
        addHCDButterfly(on: root)
        addHCDStone(on: root)
        addHCDSoil(on: root)
        addHCDCloth(on: root)
        addHCDBase(on: root)
        addHCDShadow(on: root)
        polishSoftRoundPenBarrelMossCrestMaterials(on: root)
    }

    private static func addHCDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHCDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCDBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softRoundPenBarrelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCDStems(on root: SCNNode) {
        if root.childNode(withName: "htHCDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCDStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softRoundPenBarrelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHCDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHCDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCDLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softRoundPenBarrelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHCDBees(on root: SCNNode) {
        if root.childNode(withName: "htHCDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCDBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softRoundPenBarrelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCDDew(on root: SCNNode) {
        if root.childNode(withName: "htHCDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCDDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softRoundPenBarrelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHCDGrass(on root: SCNNode) {
        if root.childNode(withName: "htHCDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCDGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softRoundPenBarrelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHCDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHCDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCDButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softRoundPenBarrelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCDStone(on root: SCNNode) {
        if root.childNode(withName: "htHCDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCDStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softRoundPenBarrelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHCDSoil(on root: SCNNode) {
        if root.childNode(withName: "htHCDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCDSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRoundPenBarrelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCDCloth(on root: SCNNode) {
        if root.childNode(withName: "htHCDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCDCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRoundPenBarrelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCDBase(on root: SCNNode) {
        if root.childNode(withName: "htHCDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCDBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRoundPenBarrelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCDShadow(on root: SCNNode) {
        if root.childNode(withName: "htHCDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCDShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRoundPenBarrelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRoundPenBarrelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
