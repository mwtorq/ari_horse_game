import SceneKit
import UIKit

/// Soft HT SoftAsterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAsterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPhwBlooms(on: root)
        addPhwStems(on: root)
        addPhwLeaves(on: root)
        addPhwBees(on: root)
        addPhwDew(on: root)
        addPhwGrass(on: root)
        addPhwButterfly(on: root)
        addPhwStone(on: root)
        addPhwSoil(on: root)
        addPhwCloth(on: root)
        addPhwBase(on: root)
        addPhwShadow(on: root)
        polishSoftAsterMossCrestMaterials(on: root)
    }

    private static func addPhwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPhwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPhwBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softAsterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPhwStems(on root: SCNNode) {
        if root.childNode(withName: "htPhwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPhwStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softAsterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPhwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPhwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPhwLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softAsterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPhwBees(on root: SCNNode) {
        if root.childNode(withName: "htPhwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPhwBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softAsterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPhwDew(on root: SCNNode) {
        if root.childNode(withName: "htPhwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPhwDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softAsterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPhwGrass(on root: SCNNode) {
        if root.childNode(withName: "htPhwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPhwGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softAsterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPhwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPhwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPhwButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softAsterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPhwStone(on root: SCNNode) {
        if root.childNode(withName: "htPhwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPhwStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softAsterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPhwSoil(on root: SCNNode) {
        if root.childNode(withName: "htPhwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPhwSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAsterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPhwCloth(on root: SCNNode) {
        if root.childNode(withName: "htPhwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPhwCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAsterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPhwBase(on root: SCNNode) {
        if root.childNode(withName: "htPhwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPhwBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAsterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPhwShadow(on root: SCNNode) {
        if root.childNode(withName: "htPhwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPhwShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAsterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAsterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
