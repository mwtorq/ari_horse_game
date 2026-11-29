import SceneKit
import UIKit

/// Soft HT SoftGourd accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGourdLook3D {

    static func applyAll(on root: SCNNode) {
        addGrdBlooms(on: root)
        addGrdStems(on: root)
        addGrdLeaves(on: root)
        addGrdBees(on: root)
        addGrdDew(on: root)
        addGrdGrass(on: root)
        addGrdButterfly(on: root)
        addGrdStone(on: root)
        addGrdSoil(on: root)
        addGrdCloth(on: root)
        addGrdBase(on: root)
        addGrdShadow(on: root)
        polishSoftGourdMaterials(on: root)
    }

    private static func addGrdBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGrdBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrdBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGourdBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGrdStems(on root: SCNNode) {
        if root.childNode(withName: "htGrdStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrdStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGourdStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGrdLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGrdLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrdLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGourdLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGrdBees(on root: SCNNode) {
        if root.childNode(withName: "htGrdBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrdBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGourdBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGrdDew(on root: SCNNode) {
        if root.childNode(withName: "htGrdDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrdDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGourdDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGrdGrass(on root: SCNNode) {
        if root.childNode(withName: "htGrdGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrdGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGourdGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGrdButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGrdButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrdButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGourdButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGrdStone(on root: SCNNode) {
        if root.childNode(withName: "htGrdStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrdStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGourdStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGrdSoil(on root: SCNNode) {
        if root.childNode(withName: "htGrdSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrdSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGourdSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGrdCloth(on root: SCNNode) {
        if root.childNode(withName: "htGrdCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrdCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGourdCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGrdBase(on root: SCNNode) {
        if root.childNode(withName: "htGrdBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrdBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGourdBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGrdShadow(on root: SCNNode) {
        if root.childNode(withName: "htGrdShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrdShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGourdShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGourdMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
