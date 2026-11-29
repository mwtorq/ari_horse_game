import SceneKit
import UIKit

/// Soft HT SoftCenterPunchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCenterPunchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCDBBlooms(on: root)
        addCDBStems(on: root)
        addCDBLeaves(on: root)
        addCDBBees(on: root)
        addCDBDew(on: root)
        addCDBGrass(on: root)
        addCDBButterfly(on: root)
        addCDBStone(on: root)
        addCDBSoil(on: root)
        addCDBCloth(on: root)
        addCDBBase(on: root)
        addCDBShadow(on: root)
        polishSoftCenterPunchMossCrestMaterials(on: root)
    }

    private static func addCDBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCDBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDBBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCenterPunchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDBStems(on root: SCNNode) {
        if root.childNode(withName: "htCDBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDBStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCenterPunchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCDBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCDBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDBLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCenterPunchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCDBBees(on root: SCNNode) {
        if root.childNode(withName: "htCDBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDBBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCenterPunchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDBDew(on root: SCNNode) {
        if root.childNode(withName: "htCDBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDBDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCenterPunchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCDBGrass(on root: SCNNode) {
        if root.childNode(withName: "htCDBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDBGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCenterPunchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCDBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCDBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDBButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCenterPunchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDBStone(on root: SCNNode) {
        if root.childNode(withName: "htCDBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDBStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCenterPunchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCDBSoil(on root: SCNNode) {
        if root.childNode(withName: "htCDBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDBSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCenterPunchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDBCloth(on root: SCNNode) {
        if root.childNode(withName: "htCDBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDBCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCenterPunchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDBBase(on root: SCNNode) {
        if root.childNode(withName: "htCDBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDBBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCenterPunchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDBShadow(on root: SCNNode) {
        if root.childNode(withName: "htCDBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDBShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCenterPunchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCenterPunchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
