import SceneKit
import UIKit

/// Soft HT SoftPatternBitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPatternBitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDFBBlooms(on: root)
        addDFBStems(on: root)
        addDFBLeaves(on: root)
        addDFBBees(on: root)
        addDFBDew(on: root)
        addDFBGrass(on: root)
        addDFBButterfly(on: root)
        addDFBStone(on: root)
        addDFBSoil(on: root)
        addDFBCloth(on: root)
        addDFBBase(on: root)
        addDFBShadow(on: root)
        polishSoftPatternBitMossCrestMaterials(on: root)
    }

    private static func addDFBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDFBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFBBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPatternBitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFBStems(on root: SCNNode) {
        if root.childNode(withName: "htDFBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFBStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPatternBitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDFBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDFBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFBLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPatternBitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDFBBees(on root: SCNNode) {
        if root.childNode(withName: "htDFBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFBBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPatternBitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFBDew(on root: SCNNode) {
        if root.childNode(withName: "htDFBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFBDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPatternBitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDFBGrass(on root: SCNNode) {
        if root.childNode(withName: "htDFBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFBGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPatternBitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDFBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDFBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFBButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPatternBitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFBStone(on root: SCNNode) {
        if root.childNode(withName: "htDFBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFBStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPatternBitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDFBSoil(on root: SCNNode) {
        if root.childNode(withName: "htDFBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFBSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPatternBitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFBCloth(on root: SCNNode) {
        if root.childNode(withName: "htDFBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFBCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPatternBitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFBBase(on root: SCNNode) {
        if root.childNode(withName: "htDFBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFBBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPatternBitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFBShadow(on root: SCNNode) {
        if root.childNode(withName: "htDFBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFBShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPatternBitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPatternBitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
