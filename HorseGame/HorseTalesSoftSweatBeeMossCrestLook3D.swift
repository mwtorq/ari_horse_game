import SceneKit
import UIKit

/// Soft HT SoftSweatBeeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSweatBeeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDhwBlooms(on: root)
        addDhwStems(on: root)
        addDhwLeaves(on: root)
        addDhwBees(on: root)
        addDhwDew(on: root)
        addDhwGrass(on: root)
        addDhwButterfly(on: root)
        addDhwStone(on: root)
        addDhwSoil(on: root)
        addDhwCloth(on: root)
        addDhwBase(on: root)
        addDhwShadow(on: root)
        polishSoftSweatBeeMossCrestMaterials(on: root)
    }

    private static func addDhwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDhwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDhwBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSweatBeeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDhwStems(on root: SCNNode) {
        if root.childNode(withName: "htDhwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDhwStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSweatBeeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDhwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDhwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDhwLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSweatBeeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDhwBees(on root: SCNNode) {
        if root.childNode(withName: "htDhwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDhwBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSweatBeeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDhwDew(on root: SCNNode) {
        if root.childNode(withName: "htDhwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDhwDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSweatBeeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDhwGrass(on root: SCNNode) {
        if root.childNode(withName: "htDhwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDhwGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSweatBeeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDhwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDhwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDhwButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSweatBeeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDhwStone(on root: SCNNode) {
        if root.childNode(withName: "htDhwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDhwStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSweatBeeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDhwSoil(on root: SCNNode) {
        if root.childNode(withName: "htDhwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDhwSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSweatBeeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDhwCloth(on root: SCNNode) {
        if root.childNode(withName: "htDhwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDhwCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSweatBeeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDhwBase(on root: SCNNode) {
        if root.childNode(withName: "htDhwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDhwBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSweatBeeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDhwShadow(on root: SCNNode) {
        if root.childNode(withName: "htDhwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDhwShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSweatBeeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSweatBeeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
