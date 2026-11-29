import SceneKit
import UIKit

/// Soft HT SoftGardenPeaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGardenPeaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addABXBlooms(on: root)
        addABXStems(on: root)
        addABXLeaves(on: root)
        addABXBees(on: root)
        addABXDew(on: root)
        addABXGrass(on: root)
        addABXButterfly(on: root)
        addABXStone(on: root)
        addABXSoil(on: root)
        addABXCloth(on: root)
        addABXBase(on: root)
        addABXShadow(on: root)
        polishSoftGardenPeaMossCrestMaterials(on: root)
    }

    private static func addABXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htABXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABXBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softGardenPeaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABXStems(on root: SCNNode) {
        if root.childNode(withName: "htABXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABXStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softGardenPeaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addABXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htABXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABXLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softGardenPeaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addABXBees(on root: SCNNode) {
        if root.childNode(withName: "htABXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABXBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softGardenPeaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABXDew(on root: SCNNode) {
        if root.childNode(withName: "htABXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABXDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softGardenPeaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addABXGrass(on root: SCNNode) {
        if root.childNode(withName: "htABXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABXGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softGardenPeaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addABXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htABXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABXButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softGardenPeaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABXStone(on root: SCNNode) {
        if root.childNode(withName: "htABXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABXStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softGardenPeaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addABXSoil(on root: SCNNode) {
        if root.childNode(withName: "htABXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABXSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGardenPeaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABXCloth(on root: SCNNode) {
        if root.childNode(withName: "htABXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABXCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGardenPeaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABXBase(on root: SCNNode) {
        if root.childNode(withName: "htABXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABXBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGardenPeaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABXShadow(on root: SCNNode) {
        if root.childNode(withName: "htABXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABXShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGardenPeaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGardenPeaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
