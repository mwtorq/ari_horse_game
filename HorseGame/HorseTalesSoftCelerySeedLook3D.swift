import SceneKit
import UIKit

/// Soft HT SoftCelerySeed accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCelerySeedLook3D {

    static func applyAll(on root: SCNNode) {
        addClsBlooms(on: root)
        addClsStems(on: root)
        addClsLeaves(on: root)
        addClsBees(on: root)
        addClsDew(on: root)
        addClsGrass(on: root)
        addClsButterfly(on: root)
        addClsStone(on: root)
        addClsSoil(on: root)
        addClsCloth(on: root)
        addClsBase(on: root)
        addClsShadow(on: root)
        polishSoftCelerySeedMaterials(on: root)
    }

    private static func addClsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htClsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClsBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCelerySeedBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addClsStems(on root: SCNNode) {
        if root.childNode(withName: "htClsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClsStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCelerySeedStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addClsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htClsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClsLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCelerySeedLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addClsBees(on root: SCNNode) {
        if root.childNode(withName: "htClsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClsBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCelerySeedBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addClsDew(on root: SCNNode) {
        if root.childNode(withName: "htClsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClsDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCelerySeedDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addClsGrass(on root: SCNNode) {
        if root.childNode(withName: "htClsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClsGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCelerySeedGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addClsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htClsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClsButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCelerySeedButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addClsStone(on root: SCNNode) {
        if root.childNode(withName: "htClsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClsStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCelerySeedStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addClsSoil(on root: SCNNode) {
        if root.childNode(withName: "htClsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClsSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCelerySeedSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addClsCloth(on root: SCNNode) {
        if root.childNode(withName: "htClsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClsCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCelerySeedCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addClsBase(on root: SCNNode) {
        if root.childNode(withName: "htClsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClsBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCelerySeedBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addClsShadow(on root: SCNNode) {
        if root.childNode(withName: "htClsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClsShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCelerySeedShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCelerySeedMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
