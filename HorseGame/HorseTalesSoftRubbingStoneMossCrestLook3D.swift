import SceneKit
import UIKit

/// Soft HT SoftRubbingStoneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRubbingStoneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDGUBlooms(on: root)
        addDGUStems(on: root)
        addDGULeaves(on: root)
        addDGUBees(on: root)
        addDGUDew(on: root)
        addDGUGrass(on: root)
        addDGUButterfly(on: root)
        addDGUStone(on: root)
        addDGUSoil(on: root)
        addDGUCloth(on: root)
        addDGUBase(on: root)
        addDGUShadow(on: root)
        polishSoftRubbingStoneMossCrestMaterials(on: root)
    }

    private static func addDGUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDGUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGUBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softRubbingStoneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGUStems(on root: SCNNode) {
        if root.childNode(withName: "htDGUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGUStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softRubbingStoneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDGULeaves(on root: SCNNode) {
        if root.childNode(withName: "htDGULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGULeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softRubbingStoneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDGUBees(on root: SCNNode) {
        if root.childNode(withName: "htDGUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGUBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softRubbingStoneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGUDew(on root: SCNNode) {
        if root.childNode(withName: "htDGUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGUDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softRubbingStoneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDGUGrass(on root: SCNNode) {
        if root.childNode(withName: "htDGUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGUGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softRubbingStoneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDGUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDGUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGUButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softRubbingStoneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGUStone(on root: SCNNode) {
        if root.childNode(withName: "htDGUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGUStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softRubbingStoneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDGUSoil(on root: SCNNode) {
        if root.childNode(withName: "htDGUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGUSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRubbingStoneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGUCloth(on root: SCNNode) {
        if root.childNode(withName: "htDGUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGUCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRubbingStoneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGUBase(on root: SCNNode) {
        if root.childNode(withName: "htDGUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGUBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRubbingStoneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGUShadow(on root: SCNNode) {
        if root.childNode(withName: "htDGUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGUShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRubbingStoneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRubbingStoneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
