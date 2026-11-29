import SceneKit
import UIKit

/// Soft HT SoftCicadaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCicadaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGhuBlooms(on: root)
        addGhuStems(on: root)
        addGhuLeaves(on: root)
        addGhuBees(on: root)
        addGhuDew(on: root)
        addGhuGrass(on: root)
        addGhuButterfly(on: root)
        addGhuStone(on: root)
        addGhuSoil(on: root)
        addGhuCloth(on: root)
        addGhuBase(on: root)
        addGhuShadow(on: root)
        polishSoftCicadaMossCrestMaterials(on: root)
    }

    private static func addGhuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGhuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhuBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCicadaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGhuStems(on root: SCNNode) {
        if root.childNode(withName: "htGhuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhuStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCicadaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGhuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGhuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhuLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCicadaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGhuBees(on root: SCNNode) {
        if root.childNode(withName: "htGhuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhuBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCicadaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGhuDew(on root: SCNNode) {
        if root.childNode(withName: "htGhuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhuDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCicadaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGhuGrass(on root: SCNNode) {
        if root.childNode(withName: "htGhuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhuGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCicadaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGhuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGhuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhuButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCicadaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGhuStone(on root: SCNNode) {
        if root.childNode(withName: "htGhuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhuStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCicadaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGhuSoil(on root: SCNNode) {
        if root.childNode(withName: "htGhuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhuSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCicadaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGhuCloth(on root: SCNNode) {
        if root.childNode(withName: "htGhuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhuCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCicadaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGhuBase(on root: SCNNode) {
        if root.childNode(withName: "htGhuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhuBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCicadaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGhuShadow(on root: SCNNode) {
        if root.childNode(withName: "htGhuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhuShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCicadaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCicadaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
