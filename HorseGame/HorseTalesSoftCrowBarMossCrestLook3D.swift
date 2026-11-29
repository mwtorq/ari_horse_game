import SceneKit
import UIKit

/// Soft HT SoftCrowBarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrowBarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDAYBlooms(on: root)
        addDAYStems(on: root)
        addDAYLeaves(on: root)
        addDAYBees(on: root)
        addDAYDew(on: root)
        addDAYGrass(on: root)
        addDAYButterfly(on: root)
        addDAYStone(on: root)
        addDAYSoil(on: root)
        addDAYCloth(on: root)
        addDAYBase(on: root)
        addDAYShadow(on: root)
        polishSoftCrowBarMossCrestMaterials(on: root)
    }

    private static func addDAYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDAYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAYBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrowBarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDAYStems(on root: SCNNode) {
        if root.childNode(withName: "htDAYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAYStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrowBarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDAYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDAYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAYLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrowBarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDAYBees(on root: SCNNode) {
        if root.childNode(withName: "htDAYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAYBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrowBarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDAYDew(on root: SCNNode) {
        if root.childNode(withName: "htDAYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAYDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrowBarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDAYGrass(on root: SCNNode) {
        if root.childNode(withName: "htDAYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAYGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrowBarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDAYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDAYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAYButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrowBarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDAYStone(on root: SCNNode) {
        if root.childNode(withName: "htDAYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAYStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrowBarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDAYSoil(on root: SCNNode) {
        if root.childNode(withName: "htDAYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAYSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrowBarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDAYCloth(on root: SCNNode) {
        if root.childNode(withName: "htDAYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAYCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrowBarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDAYBase(on root: SCNNode) {
        if root.childNode(withName: "htDAYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAYBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrowBarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDAYShadow(on root: SCNNode) {
        if root.childNode(withName: "htDAYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAYShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrowBarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrowBarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
