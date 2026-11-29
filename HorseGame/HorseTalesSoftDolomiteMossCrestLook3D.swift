import SceneKit
import UIKit

/// Soft HT SoftDolomiteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDolomiteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQguBlooms(on: root)
        addQguStems(on: root)
        addQguLeaves(on: root)
        addQguBees(on: root)
        addQguDew(on: root)
        addQguGrass(on: root)
        addQguButterfly(on: root)
        addQguStone(on: root)
        addQguSoil(on: root)
        addQguCloth(on: root)
        addQguBase(on: root)
        addQguShadow(on: root)
        polishSoftDolomiteMossCrestMaterials(on: root)
    }

    private static func addQguBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQguBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQguBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softDolomiteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQguStems(on root: SCNNode) {
        if root.childNode(withName: "htQguStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQguStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softDolomiteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQguLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQguLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQguLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softDolomiteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQguBees(on root: SCNNode) {
        if root.childNode(withName: "htQguBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQguBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softDolomiteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQguDew(on root: SCNNode) {
        if root.childNode(withName: "htQguDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQguDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softDolomiteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQguGrass(on root: SCNNode) {
        if root.childNode(withName: "htQguGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQguGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softDolomiteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQguButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQguButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQguButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softDolomiteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQguStone(on root: SCNNode) {
        if root.childNode(withName: "htQguStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQguStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softDolomiteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQguSoil(on root: SCNNode) {
        if root.childNode(withName: "htQguSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQguSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDolomiteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQguCloth(on root: SCNNode) {
        if root.childNode(withName: "htQguCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQguCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDolomiteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQguBase(on root: SCNNode) {
        if root.childNode(withName: "htQguBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQguBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDolomiteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQguShadow(on root: SCNNode) {
        if root.childNode(withName: "htQguShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQguShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDolomiteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDolomiteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
