import SceneKit
import UIKit

/// Soft HT SoftDrillStopMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDrillStopMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDEDBlooms(on: root)
        addDEDStems(on: root)
        addDEDLeaves(on: root)
        addDEDBees(on: root)
        addDEDDew(on: root)
        addDEDGrass(on: root)
        addDEDButterfly(on: root)
        addDEDStone(on: root)
        addDEDSoil(on: root)
        addDEDCloth(on: root)
        addDEDBase(on: root)
        addDEDShadow(on: root)
        polishSoftDrillStopMossCrestMaterials(on: root)
    }

    private static func addDEDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDEDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEDBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softDrillStopMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEDStems(on root: SCNNode) {
        if root.childNode(withName: "htDEDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEDStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softDrillStopMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDEDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDEDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEDLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softDrillStopMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDEDBees(on root: SCNNode) {
        if root.childNode(withName: "htDEDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEDBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softDrillStopMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEDDew(on root: SCNNode) {
        if root.childNode(withName: "htDEDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEDDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softDrillStopMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDEDGrass(on root: SCNNode) {
        if root.childNode(withName: "htDEDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEDGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softDrillStopMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDEDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDEDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEDButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softDrillStopMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEDStone(on root: SCNNode) {
        if root.childNode(withName: "htDEDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEDStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softDrillStopMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDEDSoil(on root: SCNNode) {
        if root.childNode(withName: "htDEDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEDSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDrillStopMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEDCloth(on root: SCNNode) {
        if root.childNode(withName: "htDEDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEDCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDrillStopMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEDBase(on root: SCNNode) {
        if root.childNode(withName: "htDEDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEDBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDrillStopMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEDShadow(on root: SCNNode) {
        if root.childNode(withName: "htDEDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEDShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDrillStopMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDrillStopMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
