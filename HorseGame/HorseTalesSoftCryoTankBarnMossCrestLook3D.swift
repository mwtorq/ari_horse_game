import SceneKit
import UIKit

/// Soft HT SoftCryoTankBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCryoTankBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGCDBlooms(on: root)
        addGCDStems(on: root)
        addGCDLeaves(on: root)
        addGCDBees(on: root)
        addGCDDew(on: root)
        addGCDGrass(on: root)
        addGCDButterfly(on: root)
        addGCDStone(on: root)
        addGCDSoil(on: root)
        addGCDCloth(on: root)
        addGCDBase(on: root)
        addGCDShadow(on: root)
        polishSoftCryoTankBarnMossCrestMaterials(on: root)
    }

    private static func addGCDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGCDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCDBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCryoTankBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCDStems(on root: SCNNode) {
        if root.childNode(withName: "htGCDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCDStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCryoTankBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGCDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGCDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCDLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCryoTankBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGCDBees(on root: SCNNode) {
        if root.childNode(withName: "htGCDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCDBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCryoTankBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCDDew(on root: SCNNode) {
        if root.childNode(withName: "htGCDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCDDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCryoTankBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGCDGrass(on root: SCNNode) {
        if root.childNode(withName: "htGCDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCDGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCryoTankBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGCDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGCDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCDButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCryoTankBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCDStone(on root: SCNNode) {
        if root.childNode(withName: "htGCDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCDStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCryoTankBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGCDSoil(on root: SCNNode) {
        if root.childNode(withName: "htGCDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCDSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCryoTankBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCDCloth(on root: SCNNode) {
        if root.childNode(withName: "htGCDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCDCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCryoTankBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCDBase(on root: SCNNode) {
        if root.childNode(withName: "htGCDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCDBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCryoTankBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCDShadow(on root: SCNNode) {
        if root.childNode(withName: "htGCDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCDShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCryoTankBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCryoTankBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
