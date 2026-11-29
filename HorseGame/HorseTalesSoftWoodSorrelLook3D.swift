import SceneKit
import UIKit

/// Soft HT SoftWoodSorrel accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWoodSorrelLook3D {

    static func applyAll(on root: SCNNode) {
        addWsoBlooms(on: root)
        addWsoStems(on: root)
        addWsoLeaves(on: root)
        addWsoBees(on: root)
        addWsoDew(on: root)
        addWsoGrass(on: root)
        addWsoButterfly(on: root)
        addWsoStone(on: root)
        addWsoSoil(on: root)
        addWsoCloth(on: root)
        addWsoBase(on: root)
        addWsoShadow(on: root)
        polishSoftWoodSorrelMaterials(on: root)
    }

    private static func addWsoBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWsoBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsoBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWoodSorrelBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWsoStems(on root: SCNNode) {
        if root.childNode(withName: "htWsoStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsoStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWoodSorrelStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWsoLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWsoLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsoLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWoodSorrelLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWsoBees(on root: SCNNode) {
        if root.childNode(withName: "htWsoBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsoBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWoodSorrelBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWsoDew(on root: SCNNode) {
        if root.childNode(withName: "htWsoDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsoDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWoodSorrelDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWsoGrass(on root: SCNNode) {
        if root.childNode(withName: "htWsoGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsoGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWoodSorrelGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWsoButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWsoButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsoButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWoodSorrelButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWsoStone(on root: SCNNode) {
        if root.childNode(withName: "htWsoStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsoStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWoodSorrelStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWsoSoil(on root: SCNNode) {
        if root.childNode(withName: "htWsoSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsoSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWoodSorrelSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWsoCloth(on root: SCNNode) {
        if root.childNode(withName: "htWsoCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsoCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWoodSorrelCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWsoBase(on root: SCNNode) {
        if root.childNode(withName: "htWsoBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsoBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWoodSorrelBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWsoShadow(on root: SCNNode) {
        if root.childNode(withName: "htWsoShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsoShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWoodSorrelShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWoodSorrelMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
