import SceneKit
import UIKit

/// Soft HT SoftRollerDrumMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRollerDrumMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCACBlooms(on: root)
        addCACStems(on: root)
        addCACLeaves(on: root)
        addCACBees(on: root)
        addCACDew(on: root)
        addCACGrass(on: root)
        addCACButterfly(on: root)
        addCACStone(on: root)
        addCACSoil(on: root)
        addCACCloth(on: root)
        addCACBase(on: root)
        addCACShadow(on: root)
        polishSoftRollerDrumMossCrestMaterials(on: root)
    }

    private static func addCACBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCACBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCACBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softRollerDrumMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCACStems(on root: SCNNode) {
        if root.childNode(withName: "htCACStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCACStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softRollerDrumMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCACLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCACLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCACLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softRollerDrumMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCACBees(on root: SCNNode) {
        if root.childNode(withName: "htCACBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCACBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softRollerDrumMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCACDew(on root: SCNNode) {
        if root.childNode(withName: "htCACDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCACDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softRollerDrumMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCACGrass(on root: SCNNode) {
        if root.childNode(withName: "htCACGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCACGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softRollerDrumMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCACButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCACButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCACButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softRollerDrumMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCACStone(on root: SCNNode) {
        if root.childNode(withName: "htCACStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCACStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softRollerDrumMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCACSoil(on root: SCNNode) {
        if root.childNode(withName: "htCACSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCACSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRollerDrumMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCACCloth(on root: SCNNode) {
        if root.childNode(withName: "htCACCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCACCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRollerDrumMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCACBase(on root: SCNNode) {
        if root.childNode(withName: "htCACBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCACBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRollerDrumMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCACShadow(on root: SCNNode) {
        if root.childNode(withName: "htCACShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCACShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRollerDrumMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRollerDrumMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
