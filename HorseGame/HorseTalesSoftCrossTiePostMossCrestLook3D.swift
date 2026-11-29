import SceneKit
import UIKit

/// Soft HT SoftCrossTiePostMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrossTiePostMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHCYBlooms(on: root)
        addHCYStems(on: root)
        addHCYLeaves(on: root)
        addHCYBees(on: root)
        addHCYDew(on: root)
        addHCYGrass(on: root)
        addHCYButterfly(on: root)
        addHCYStone(on: root)
        addHCYSoil(on: root)
        addHCYCloth(on: root)
        addHCYBase(on: root)
        addHCYShadow(on: root)
        polishSoftCrossTiePostMossCrestMaterials(on: root)
    }

    private static func addHCYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHCYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCYBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrossTiePostMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCYStems(on root: SCNNode) {
        if root.childNode(withName: "htHCYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCYStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrossTiePostMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHCYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHCYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCYLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrossTiePostMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHCYBees(on root: SCNNode) {
        if root.childNode(withName: "htHCYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCYBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrossTiePostMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCYDew(on root: SCNNode) {
        if root.childNode(withName: "htHCYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCYDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrossTiePostMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHCYGrass(on root: SCNNode) {
        if root.childNode(withName: "htHCYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCYGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrossTiePostMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHCYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHCYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCYButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrossTiePostMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCYStone(on root: SCNNode) {
        if root.childNode(withName: "htHCYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCYStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrossTiePostMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHCYSoil(on root: SCNNode) {
        if root.childNode(withName: "htHCYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCYSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCrossTiePostMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCYCloth(on root: SCNNode) {
        if root.childNode(withName: "htHCYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCYCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCrossTiePostMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCYBase(on root: SCNNode) {
        if root.childNode(withName: "htHCYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCYBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCrossTiePostMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCYShadow(on root: SCNNode) {
        if root.childNode(withName: "htHCYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCYShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCrossTiePostMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrossTiePostMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
