import SceneKit
import UIKit

/// Soft HT SoftSawChainMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSawChainMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDKBBlooms(on: root)
        addDKBStems(on: root)
        addDKBLeaves(on: root)
        addDKBBees(on: root)
        addDKBDew(on: root)
        addDKBGrass(on: root)
        addDKBButterfly(on: root)
        addDKBStone(on: root)
        addDKBSoil(on: root)
        addDKBCloth(on: root)
        addDKBBase(on: root)
        addDKBShadow(on: root)
        polishSoftSawChainMossCrestMaterials(on: root)
    }

    private static func addDKBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDKBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKBBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSawChainMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKBStems(on root: SCNNode) {
        if root.childNode(withName: "htDKBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKBStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSawChainMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDKBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDKBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKBLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSawChainMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDKBBees(on root: SCNNode) {
        if root.childNode(withName: "htDKBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKBBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSawChainMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKBDew(on root: SCNNode) {
        if root.childNode(withName: "htDKBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKBDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSawChainMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDKBGrass(on root: SCNNode) {
        if root.childNode(withName: "htDKBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKBGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSawChainMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDKBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDKBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKBButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSawChainMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKBStone(on root: SCNNode) {
        if root.childNode(withName: "htDKBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKBStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSawChainMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDKBSoil(on root: SCNNode) {
        if root.childNode(withName: "htDKBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKBSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSawChainMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKBCloth(on root: SCNNode) {
        if root.childNode(withName: "htDKBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKBCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSawChainMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKBBase(on root: SCNNode) {
        if root.childNode(withName: "htDKBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKBBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSawChainMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKBShadow(on root: SCNNode) {
        if root.childNode(withName: "htDKBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKBShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSawChainMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSawChainMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
