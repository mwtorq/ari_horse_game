import SceneKit
import UIKit

/// Soft HT SoftPackingTapeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPackingTapeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDHCBlooms(on: root)
        addDHCStems(on: root)
        addDHCLeaves(on: root)
        addDHCBees(on: root)
        addDHCDew(on: root)
        addDHCGrass(on: root)
        addDHCButterfly(on: root)
        addDHCStone(on: root)
        addDHCSoil(on: root)
        addDHCCloth(on: root)
        addDHCBase(on: root)
        addDHCShadow(on: root)
        polishSoftPackingTapeMossCrestMaterials(on: root)
    }

    private static func addDHCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDHCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHCBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPackingTapeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHCStems(on root: SCNNode) {
        if root.childNode(withName: "htDHCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHCStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPackingTapeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDHCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDHCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHCLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPackingTapeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDHCBees(on root: SCNNode) {
        if root.childNode(withName: "htDHCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHCBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPackingTapeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHCDew(on root: SCNNode) {
        if root.childNode(withName: "htDHCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHCDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPackingTapeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDHCGrass(on root: SCNNode) {
        if root.childNode(withName: "htDHCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHCGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPackingTapeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDHCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDHCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHCButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPackingTapeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHCStone(on root: SCNNode) {
        if root.childNode(withName: "htDHCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHCStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPackingTapeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDHCSoil(on root: SCNNode) {
        if root.childNode(withName: "htDHCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHCSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPackingTapeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHCCloth(on root: SCNNode) {
        if root.childNode(withName: "htDHCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHCCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPackingTapeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHCBase(on root: SCNNode) {
        if root.childNode(withName: "htDHCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHCBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPackingTapeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHCShadow(on root: SCNNode) {
        if root.childNode(withName: "htDHCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHCShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPackingTapeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPackingTapeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
