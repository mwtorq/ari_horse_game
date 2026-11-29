import SceneKit
import UIKit

/// Soft HT SoftGloveWinterBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGloveWinterBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFKVBlooms(on: root)
        addFKVStems(on: root)
        addFKVLeaves(on: root)
        addFKVBees(on: root)
        addFKVDew(on: root)
        addFKVGrass(on: root)
        addFKVButterfly(on: root)
        addFKVStone(on: root)
        addFKVSoil(on: root)
        addFKVCloth(on: root)
        addFKVBase(on: root)
        addFKVShadow(on: root)
        polishSoftGloveWinterBarnMossCrestMaterials(on: root)
    }

    private static func addFKVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFKVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKVBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softGloveWinterBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKVStems(on root: SCNNode) {
        if root.childNode(withName: "htFKVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKVStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softGloveWinterBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFKVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFKVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKVLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softGloveWinterBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFKVBees(on root: SCNNode) {
        if root.childNode(withName: "htFKVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKVBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softGloveWinterBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKVDew(on root: SCNNode) {
        if root.childNode(withName: "htFKVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKVDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softGloveWinterBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFKVGrass(on root: SCNNode) {
        if root.childNode(withName: "htFKVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKVGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softGloveWinterBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFKVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFKVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKVButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softGloveWinterBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKVStone(on root: SCNNode) {
        if root.childNode(withName: "htFKVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKVStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softGloveWinterBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFKVSoil(on root: SCNNode) {
        if root.childNode(withName: "htFKVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKVSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGloveWinterBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKVCloth(on root: SCNNode) {
        if root.childNode(withName: "htFKVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKVCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGloveWinterBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKVBase(on root: SCNNode) {
        if root.childNode(withName: "htFKVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKVBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGloveWinterBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKVShadow(on root: SCNNode) {
        if root.childNode(withName: "htFKVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKVShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGloveWinterBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGloveWinterBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
