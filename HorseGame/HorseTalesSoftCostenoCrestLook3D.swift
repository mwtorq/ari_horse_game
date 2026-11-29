import SceneKit
import UIKit

/// Soft HT SoftCostenoCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCostenoCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCotBlooms(on: root)
        addCotStems(on: root)
        addCotLeaves(on: root)
        addCotBees(on: root)
        addCotDew(on: root)
        addCotGrass(on: root)
        addCotButterfly(on: root)
        addCotStone(on: root)
        addCotSoil(on: root)
        addCotCloth(on: root)
        addCotBase(on: root)
        addCotShadow(on: root)
        polishSoftCostenoCrestMaterials(on: root)
    }

    private static func addCotBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCotBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCotBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCostenoCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCotStems(on root: SCNNode) {
        if root.childNode(withName: "htCotStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCotStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCostenoCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCotLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCotLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCotLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCostenoCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCotBees(on root: SCNNode) {
        if root.childNode(withName: "htCotBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCotBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCostenoCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCotDew(on root: SCNNode) {
        if root.childNode(withName: "htCotDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCotDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCostenoCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCotGrass(on root: SCNNode) {
        if root.childNode(withName: "htCotGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCotGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCostenoCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCotButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCotButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCotButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCostenoCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCotStone(on root: SCNNode) {
        if root.childNode(withName: "htCotStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCotStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCostenoCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCotSoil(on root: SCNNode) {
        if root.childNode(withName: "htCotSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCotSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCostenoCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCotCloth(on root: SCNNode) {
        if root.childNode(withName: "htCotCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCotCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCostenoCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCotBase(on root: SCNNode) {
        if root.childNode(withName: "htCotBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCotBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCostenoCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCotShadow(on root: SCNNode) {
        if root.childNode(withName: "htCotShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCotShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCostenoCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCostenoCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
