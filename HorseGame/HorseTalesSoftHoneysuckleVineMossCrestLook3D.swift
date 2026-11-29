import SceneKit
import UIKit

/// Soft HT SoftHoneysuckleVineMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoneysuckleVineMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAOMBlooms(on: root)
        addAOMStems(on: root)
        addAOMLeaves(on: root)
        addAOMBees(on: root)
        addAOMDew(on: root)
        addAOMGrass(on: root)
        addAOMButterfly(on: root)
        addAOMStone(on: root)
        addAOMSoil(on: root)
        addAOMCloth(on: root)
        addAOMBase(on: root)
        addAOMShadow(on: root)
        polishSoftHoneysuckleVineMossCrestMaterials(on: root)
    }

    private static func addAOMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAOMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOMBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoneysuckleVineMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOMStems(on root: SCNNode) {
        if root.childNode(withName: "htAOMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOMStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoneysuckleVineMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAOMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAOMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOMLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoneysuckleVineMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAOMBees(on root: SCNNode) {
        if root.childNode(withName: "htAOMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOMBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoneysuckleVineMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOMDew(on root: SCNNode) {
        if root.childNode(withName: "htAOMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOMDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoneysuckleVineMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAOMGrass(on root: SCNNode) {
        if root.childNode(withName: "htAOMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOMGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoneysuckleVineMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAOMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAOMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOMButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoneysuckleVineMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOMStone(on root: SCNNode) {
        if root.childNode(withName: "htAOMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOMStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoneysuckleVineMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAOMSoil(on root: SCNNode) {
        if root.childNode(withName: "htAOMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOMSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHoneysuckleVineMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOMCloth(on root: SCNNode) {
        if root.childNode(withName: "htAOMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOMCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHoneysuckleVineMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOMBase(on root: SCNNode) {
        if root.childNode(withName: "htAOMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOMBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHoneysuckleVineMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOMShadow(on root: SCNNode) {
        if root.childNode(withName: "htAOMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOMShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHoneysuckleVineMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoneysuckleVineMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
