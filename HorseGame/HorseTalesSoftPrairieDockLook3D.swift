import SceneKit
import UIKit

/// Soft HT SoftPrairieDock accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPrairieDockLook3D {

    static func applyAll(on root: SCNNode) {
        addPrdBlooms(on: root)
        addPrdStems(on: root)
        addPrdLeaves(on: root)
        addPrdBees(on: root)
        addPrdDew(on: root)
        addPrdGrass(on: root)
        addPrdButterfly(on: root)
        addPrdStone(on: root)
        addPrdSoil(on: root)
        addPrdCloth(on: root)
        addPrdBase(on: root)
        addPrdShadow(on: root)
        polishSoftPrairieDockMaterials(on: root)
    }

    private static func addPrdBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPrdBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrdBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPrairieDockBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPrdStems(on root: SCNNode) {
        if root.childNode(withName: "htPrdStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrdStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPrairieDockStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPrdLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPrdLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrdLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPrairieDockLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPrdBees(on root: SCNNode) {
        if root.childNode(withName: "htPrdBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrdBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPrairieDockBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPrdDew(on root: SCNNode) {
        if root.childNode(withName: "htPrdDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrdDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPrairieDockDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPrdGrass(on root: SCNNode) {
        if root.childNode(withName: "htPrdGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrdGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPrairieDockGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPrdButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPrdButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrdButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPrairieDockButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPrdStone(on root: SCNNode) {
        if root.childNode(withName: "htPrdStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrdStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPrairieDockStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPrdSoil(on root: SCNNode) {
        if root.childNode(withName: "htPrdSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrdSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPrairieDockSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPrdCloth(on root: SCNNode) {
        if root.childNode(withName: "htPrdCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrdCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPrairieDockCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPrdBase(on root: SCNNode) {
        if root.childNode(withName: "htPrdBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrdBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPrairieDockBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPrdShadow(on root: SCNNode) {
        if root.childNode(withName: "htPrdShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrdShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPrairieDockShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPrairieDockMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
