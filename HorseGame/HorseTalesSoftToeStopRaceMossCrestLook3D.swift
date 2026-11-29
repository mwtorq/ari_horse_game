import SceneKit
import UIKit

/// Soft HT SoftToeStopRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftToeStopRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGNDBlooms(on: root)
        addGNDStems(on: root)
        addGNDLeaves(on: root)
        addGNDBees(on: root)
        addGNDDew(on: root)
        addGNDGrass(on: root)
        addGNDButterfly(on: root)
        addGNDStone(on: root)
        addGNDSoil(on: root)
        addGNDCloth(on: root)
        addGNDBase(on: root)
        addGNDShadow(on: root)
        polishSoftToeStopRaceMossCrestMaterials(on: root)
    }

    private static func addGNDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGNDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNDBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softToeStopRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNDStems(on root: SCNNode) {
        if root.childNode(withName: "htGNDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNDStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softToeStopRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGNDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGNDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNDLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softToeStopRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGNDBees(on root: SCNNode) {
        if root.childNode(withName: "htGNDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNDBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softToeStopRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNDDew(on root: SCNNode) {
        if root.childNode(withName: "htGNDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNDDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softToeStopRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGNDGrass(on root: SCNNode) {
        if root.childNode(withName: "htGNDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNDGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softToeStopRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGNDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGNDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNDButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softToeStopRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNDStone(on root: SCNNode) {
        if root.childNode(withName: "htGNDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNDStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softToeStopRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGNDSoil(on root: SCNNode) {
        if root.childNode(withName: "htGNDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNDSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softToeStopRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNDCloth(on root: SCNNode) {
        if root.childNode(withName: "htGNDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNDCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softToeStopRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNDBase(on root: SCNNode) {
        if root.childNode(withName: "htGNDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNDBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softToeStopRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNDShadow(on root: SCNNode) {
        if root.childNode(withName: "htGNDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNDShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softToeStopRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftToeStopRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
