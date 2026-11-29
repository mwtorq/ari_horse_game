import SceneKit
import UIKit

/// Soft HT SoftJuniorHacksawMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJuniorHacksawMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDDCBlooms(on: root)
        addDDCStems(on: root)
        addDDCLeaves(on: root)
        addDDCBees(on: root)
        addDDCDew(on: root)
        addDDCGrass(on: root)
        addDDCButterfly(on: root)
        addDDCStone(on: root)
        addDDCSoil(on: root)
        addDDCCloth(on: root)
        addDDCBase(on: root)
        addDDCShadow(on: root)
        polishSoftJuniorHacksawMossCrestMaterials(on: root)
    }

    private static func addDDCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDDCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDCBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softJuniorHacksawMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDCStems(on root: SCNNode) {
        if root.childNode(withName: "htDDCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDCStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softJuniorHacksawMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDDCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDDCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDCLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softJuniorHacksawMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDDCBees(on root: SCNNode) {
        if root.childNode(withName: "htDDCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDCBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softJuniorHacksawMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDCDew(on root: SCNNode) {
        if root.childNode(withName: "htDDCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDCDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softJuniorHacksawMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDDCGrass(on root: SCNNode) {
        if root.childNode(withName: "htDDCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDCGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softJuniorHacksawMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDDCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDDCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDCButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softJuniorHacksawMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDCStone(on root: SCNNode) {
        if root.childNode(withName: "htDDCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDCStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softJuniorHacksawMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDDCSoil(on root: SCNNode) {
        if root.childNode(withName: "htDDCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDCSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softJuniorHacksawMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDCCloth(on root: SCNNode) {
        if root.childNode(withName: "htDDCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDCCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softJuniorHacksawMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDCBase(on root: SCNNode) {
        if root.childNode(withName: "htDDCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDCBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softJuniorHacksawMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDCShadow(on root: SCNNode) {
        if root.childNode(withName: "htDDCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDCShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softJuniorHacksawMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJuniorHacksawMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
