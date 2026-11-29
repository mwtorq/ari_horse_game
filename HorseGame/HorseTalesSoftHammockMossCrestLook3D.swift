import SceneKit
import UIKit

/// Soft HT SoftHammockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHammockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAhvBlooms(on: root)
        addAhvStems(on: root)
        addAhvLeaves(on: root)
        addAhvBees(on: root)
        addAhvDew(on: root)
        addAhvGrass(on: root)
        addAhvButterfly(on: root)
        addAhvStone(on: root)
        addAhvSoil(on: root)
        addAhvCloth(on: root)
        addAhvBase(on: root)
        addAhvShadow(on: root)
        polishSoftHammockMossCrestMaterials(on: root)
    }

    private static func addAhvBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAhvBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhvBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softHammockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAhvStems(on root: SCNNode) {
        if root.childNode(withName: "htAhvStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhvStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softHammockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAhvLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAhvLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhvLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softHammockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAhvBees(on root: SCNNode) {
        if root.childNode(withName: "htAhvBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhvBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softHammockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAhvDew(on root: SCNNode) {
        if root.childNode(withName: "htAhvDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhvDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softHammockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAhvGrass(on root: SCNNode) {
        if root.childNode(withName: "htAhvGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhvGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softHammockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAhvButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAhvButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhvButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softHammockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAhvStone(on root: SCNNode) {
        if root.childNode(withName: "htAhvStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhvStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softHammockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAhvSoil(on root: SCNNode) {
        if root.childNode(withName: "htAhvSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhvSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHammockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAhvCloth(on root: SCNNode) {
        if root.childNode(withName: "htAhvCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhvCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHammockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAhvBase(on root: SCNNode) {
        if root.childNode(withName: "htAhvBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhvBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHammockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAhvShadow(on root: SCNNode) {
        if root.childNode(withName: "htAhvShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhvShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHammockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHammockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
