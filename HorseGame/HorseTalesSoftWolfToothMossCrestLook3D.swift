import SceneKit
import UIKit

/// Soft HT SoftWolfToothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWolfToothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCMNBlooms(on: root)
        addCMNStems(on: root)
        addCMNLeaves(on: root)
        addCMNBees(on: root)
        addCMNDew(on: root)
        addCMNGrass(on: root)
        addCMNButterfly(on: root)
        addCMNStone(on: root)
        addCMNSoil(on: root)
        addCMNCloth(on: root)
        addCMNBase(on: root)
        addCMNShadow(on: root)
        polishSoftWolfToothMossCrestMaterials(on: root)
    }

    private static func addCMNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCMNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMNBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWolfToothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMNStems(on root: SCNNode) {
        if root.childNode(withName: "htCMNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMNStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWolfToothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCMNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCMNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMNLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWolfToothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCMNBees(on root: SCNNode) {
        if root.childNode(withName: "htCMNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMNBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWolfToothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMNDew(on root: SCNNode) {
        if root.childNode(withName: "htCMNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMNDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWolfToothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCMNGrass(on root: SCNNode) {
        if root.childNode(withName: "htCMNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMNGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWolfToothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCMNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCMNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMNButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWolfToothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMNStone(on root: SCNNode) {
        if root.childNode(withName: "htCMNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMNStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWolfToothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCMNSoil(on root: SCNNode) {
        if root.childNode(withName: "htCMNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMNSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWolfToothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMNCloth(on root: SCNNode) {
        if root.childNode(withName: "htCMNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMNCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWolfToothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMNBase(on root: SCNNode) {
        if root.childNode(withName: "htCMNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMNBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWolfToothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMNShadow(on root: SCNNode) {
        if root.childNode(withName: "htCMNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMNShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWolfToothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWolfToothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
