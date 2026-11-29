import SceneKit
import UIKit

/// Soft HT SoftKaleRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKaleRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAIBBlooms(on: root)
        addAIBStems(on: root)
        addAIBLeaves(on: root)
        addAIBBees(on: root)
        addAIBDew(on: root)
        addAIBGrass(on: root)
        addAIBButterfly(on: root)
        addAIBStone(on: root)
        addAIBSoil(on: root)
        addAIBCloth(on: root)
        addAIBBase(on: root)
        addAIBShadow(on: root)
        polishSoftKaleRowMossCrestMaterials(on: root)
    }

    private static func addAIBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAIBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIBBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softKaleRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIBStems(on root: SCNNode) {
        if root.childNode(withName: "htAIBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIBStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softKaleRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAIBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAIBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIBLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softKaleRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAIBBees(on root: SCNNode) {
        if root.childNode(withName: "htAIBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIBBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softKaleRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIBDew(on root: SCNNode) {
        if root.childNode(withName: "htAIBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIBDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softKaleRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAIBGrass(on root: SCNNode) {
        if root.childNode(withName: "htAIBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIBGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softKaleRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAIBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAIBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIBButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softKaleRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIBStone(on root: SCNNode) {
        if root.childNode(withName: "htAIBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIBStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softKaleRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAIBSoil(on root: SCNNode) {
        if root.childNode(withName: "htAIBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIBSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softKaleRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIBCloth(on root: SCNNode) {
        if root.childNode(withName: "htAIBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIBCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softKaleRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIBBase(on root: SCNNode) {
        if root.childNode(withName: "htAIBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIBBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softKaleRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIBShadow(on root: SCNNode) {
        if root.childNode(withName: "htAIBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIBShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softKaleRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKaleRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
