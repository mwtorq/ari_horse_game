import SceneKit
import UIKit

/// Soft HT BeeBalm accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesBeeBalmLook3D {

    static func applyAll(on root: SCNNode) {
        addBbmBlooms(on: root)
        addBbmStems(on: root)
        addBbmLeaves(on: root)
        addBbmBees(on: root)
        addBbmDew(on: root)
        addBbmGrass(on: root)
        addBbmButterfly(on: root)
        addBbmStone(on: root)
        addBbmSoil(on: root)
        addBbmCloth(on: root)
        addBbmBase(on: root)
        addBbmShadow(on: root)
        polishBeeBalmMaterials(on: root)
    }

    private static func addBbmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBbmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbmBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.beeBalmBloom(index: i)
            b.position = SCNVector3(p.x + 0.5 + Float(i % 4) * 0.12, 0.2, p.z + 0.4 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBbmStems(on root: SCNNode) {
        if root.childNode(withName: "htBbmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbmStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.beeBalmStem(index: i)
            st.position = SCNVector3(p.x + 0.5 + Float(i % 4) * 0.12, 0.1, p.z + 0.4 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBbmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBbmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbmLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.beeBalmLeaf(index: i)
            l.position = SCNVector3(p.x + 0.45 + Float(i) * 0.12, 0.23, p.z + 0.35)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBbmBees(on root: SCNNode) {
        if root.childNode(withName: "htBbmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbmBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.beeBalmBee(index: i)
            b.position = SCNVector3(p.x + 0.6 + Float(i) * 0.12, 0.3, p.z + 0.5)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBbmDew(on root: SCNNode) {
        if root.childNode(withName: "htBbmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbmDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.beeBalmDew(index: i)
            d.position = SCNVector3(p.x + 0.55 + Float(i) * 0.08, 0.11, p.z + 0.45)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBbmGrass(on root: SCNNode) {
        if root.childNode(withName: "htBbmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbmGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.beeBalmGrass(index: i)
            g.position = SCNVector3(p.x + 0.4 + Float(i) * 0.1, 0.22, p.z + 0.3)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBbmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBbmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbmButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.beeBalmButterfly(index: i)
            b.position = SCNVector3(p.x + 0.65 + Float(i) * 0.2, 0.36, p.z + 0.55)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBbmStone(on root: SCNNode) {
        if root.childNode(withName: "htBbmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbmStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.beeBalmStone(index: i)
            st.position = SCNVector3(p.x + 0.35 + Float(i) * 0.18, 0.05, p.z + 0.55)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBbmSoil(on root: SCNNode) {
        if root.childNode(withName: "htBbmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbmSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let so = GeometryKit3D.beeBalmSoil()
        so.position = SCNVector3(p.x + 0.65, 0.03, p.z + 0.45)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addBbmCloth(on root: SCNNode) {
        if root.childNode(withName: "htBbmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbmCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let c = GeometryKit3D.beeBalmCloth()
        c.position = SCNVector3(p.x + 0.65, 0.04, p.z + 0.45)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addBbmBase(on root: SCNNode) {
        if root.childNode(withName: "htBbmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbmBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.beeBalmBase()
        b.position = SCNVector3(p.x + 0.65, 0.01, p.z + 0.45)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addBbmShadow(on root: SCNNode) {
        if root.childNode(withName: "htBbmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbmShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let sh = GeometryKit3D.beeBalmShadow()
        sh.position = SCNVector3(p.x + 0.65, 0.005, p.z + 0.45)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishBeeBalmMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
