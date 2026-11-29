import SceneKit
import UIKit

/// Soft HT SoftSaddleTreeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddleTreeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAXWBlooms(on: root)
        addAXWStems(on: root)
        addAXWLeaves(on: root)
        addAXWBees(on: root)
        addAXWDew(on: root)
        addAXWGrass(on: root)
        addAXWButterfly(on: root)
        addAXWStone(on: root)
        addAXWSoil(on: root)
        addAXWCloth(on: root)
        addAXWBase(on: root)
        addAXWShadow(on: root)
        polishSoftSaddleTreeMossCrestMaterials(on: root)
    }

    private static func addAXWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAXWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXWBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddleTreeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXWStems(on root: SCNNode) {
        if root.childNode(withName: "htAXWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXWStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddleTreeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAXWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAXWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXWLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddleTreeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAXWBees(on root: SCNNode) {
        if root.childNode(withName: "htAXWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXWBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddleTreeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXWDew(on root: SCNNode) {
        if root.childNode(withName: "htAXWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXWDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddleTreeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAXWGrass(on root: SCNNode) {
        if root.childNode(withName: "htAXWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXWGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddleTreeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAXWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAXWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXWButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddleTreeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXWStone(on root: SCNNode) {
        if root.childNode(withName: "htAXWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXWStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddleTreeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAXWSoil(on root: SCNNode) {
        if root.childNode(withName: "htAXWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXWSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSaddleTreeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXWCloth(on root: SCNNode) {
        if root.childNode(withName: "htAXWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXWCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSaddleTreeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXWBase(on root: SCNNode) {
        if root.childNode(withName: "htAXWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXWBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSaddleTreeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXWShadow(on root: SCNNode) {
        if root.childNode(withName: "htAXWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXWShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSaddleTreeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddleTreeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
