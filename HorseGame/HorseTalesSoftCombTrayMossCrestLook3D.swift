import SceneKit
import UIKit

/// Soft HT SoftCombTrayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCombTrayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDZBBlooms(on: root)
        addDZBStems(on: root)
        addDZBLeaves(on: root)
        addDZBBees(on: root)
        addDZBDew(on: root)
        addDZBGrass(on: root)
        addDZBButterfly(on: root)
        addDZBStone(on: root)
        addDZBSoil(on: root)
        addDZBCloth(on: root)
        addDZBBase(on: root)
        addDZBShadow(on: root)
        polishSoftCombTrayMossCrestMaterials(on: root)
    }

    private static func addDZBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDZBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZBBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCombTrayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZBStems(on root: SCNNode) {
        if root.childNode(withName: "htDZBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZBStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCombTrayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDZBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDZBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZBLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCombTrayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDZBBees(on root: SCNNode) {
        if root.childNode(withName: "htDZBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZBBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCombTrayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZBDew(on root: SCNNode) {
        if root.childNode(withName: "htDZBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZBDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCombTrayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDZBGrass(on root: SCNNode) {
        if root.childNode(withName: "htDZBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZBGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCombTrayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDZBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDZBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZBButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCombTrayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZBStone(on root: SCNNode) {
        if root.childNode(withName: "htDZBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZBStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCombTrayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDZBSoil(on root: SCNNode) {
        if root.childNode(withName: "htDZBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZBSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCombTrayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZBCloth(on root: SCNNode) {
        if root.childNode(withName: "htDZBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZBCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCombTrayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZBBase(on root: SCNNode) {
        if root.childNode(withName: "htDZBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZBBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCombTrayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZBShadow(on root: SCNNode) {
        if root.childNode(withName: "htDZBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZBShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCombTrayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCombTrayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
