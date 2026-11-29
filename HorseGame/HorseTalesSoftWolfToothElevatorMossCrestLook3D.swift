import SceneKit
import UIKit

/// Soft HT SoftWolfToothElevatorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWolfToothElevatorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGEDBlooms(on: root)
        addGEDStems(on: root)
        addGEDLeaves(on: root)
        addGEDBees(on: root)
        addGEDDew(on: root)
        addGEDGrass(on: root)
        addGEDButterfly(on: root)
        addGEDStone(on: root)
        addGEDSoil(on: root)
        addGEDCloth(on: root)
        addGEDBase(on: root)
        addGEDShadow(on: root)
        polishSoftWolfToothElevatorMossCrestMaterials(on: root)
    }

    private static func addGEDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGEDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEDBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softWolfToothElevatorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEDStems(on root: SCNNode) {
        if root.childNode(withName: "htGEDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEDStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softWolfToothElevatorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGEDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGEDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEDLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softWolfToothElevatorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGEDBees(on root: SCNNode) {
        if root.childNode(withName: "htGEDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEDBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softWolfToothElevatorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEDDew(on root: SCNNode) {
        if root.childNode(withName: "htGEDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEDDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softWolfToothElevatorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGEDGrass(on root: SCNNode) {
        if root.childNode(withName: "htGEDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEDGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softWolfToothElevatorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGEDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGEDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEDButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softWolfToothElevatorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEDStone(on root: SCNNode) {
        if root.childNode(withName: "htGEDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEDStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softWolfToothElevatorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGEDSoil(on root: SCNNode) {
        if root.childNode(withName: "htGEDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEDSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWolfToothElevatorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEDCloth(on root: SCNNode) {
        if root.childNode(withName: "htGEDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEDCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWolfToothElevatorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEDBase(on root: SCNNode) {
        if root.childNode(withName: "htGEDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEDBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWolfToothElevatorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEDShadow(on root: SCNNode) {
        if root.childNode(withName: "htGEDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEDShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWolfToothElevatorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWolfToothElevatorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
