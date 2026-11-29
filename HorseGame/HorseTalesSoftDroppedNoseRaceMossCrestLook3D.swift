import SceneKit
import UIKit

/// Soft HT SoftDroppedNoseRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDroppedNoseRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGMDBlooms(on: root)
        addGMDStems(on: root)
        addGMDLeaves(on: root)
        addGMDBees(on: root)
        addGMDDew(on: root)
        addGMDGrass(on: root)
        addGMDButterfly(on: root)
        addGMDStone(on: root)
        addGMDSoil(on: root)
        addGMDCloth(on: root)
        addGMDBase(on: root)
        addGMDShadow(on: root)
        polishSoftDroppedNoseRaceMossCrestMaterials(on: root)
    }

    private static func addGMDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGMDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMDBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softDroppedNoseRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMDStems(on root: SCNNode) {
        if root.childNode(withName: "htGMDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMDStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softDroppedNoseRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGMDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGMDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMDLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softDroppedNoseRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGMDBees(on root: SCNNode) {
        if root.childNode(withName: "htGMDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMDBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softDroppedNoseRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMDDew(on root: SCNNode) {
        if root.childNode(withName: "htGMDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMDDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softDroppedNoseRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGMDGrass(on root: SCNNode) {
        if root.childNode(withName: "htGMDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMDGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softDroppedNoseRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGMDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGMDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMDButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softDroppedNoseRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMDStone(on root: SCNNode) {
        if root.childNode(withName: "htGMDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMDStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softDroppedNoseRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGMDSoil(on root: SCNNode) {
        if root.childNode(withName: "htGMDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMDSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDroppedNoseRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMDCloth(on root: SCNNode) {
        if root.childNode(withName: "htGMDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMDCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDroppedNoseRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMDBase(on root: SCNNode) {
        if root.childNode(withName: "htGMDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMDBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDroppedNoseRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMDShadow(on root: SCNNode) {
        if root.childNode(withName: "htGMDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMDShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDroppedNoseRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDroppedNoseRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
