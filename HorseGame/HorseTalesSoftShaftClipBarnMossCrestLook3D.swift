import SceneKit
import UIKit

/// Soft HT SoftShaftClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShaftClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKGYBlooms(on: root)
        addKGYStems(on: root)
        addKGYLeaves(on: root)
        addKGYBees(on: root)
        addKGYDew(on: root)
        addKGYGrass(on: root)
        addKGYButterfly(on: root)
        addKGYStone(on: root)
        addKGYSoil(on: root)
        addKGYCloth(on: root)
        addKGYBase(on: root)
        addKGYShadow(on: root)
        polishSoftShaftClipBarnMossCrestMaterials(on: root)
    }

    private static func addKGYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKGYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGYBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softShaftClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGYStems(on root: SCNNode) {
        if root.childNode(withName: "htKGYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGYStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softShaftClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKGYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKGYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGYLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softShaftClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKGYBees(on root: SCNNode) {
        if root.childNode(withName: "htKGYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGYBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softShaftClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGYDew(on root: SCNNode) {
        if root.childNode(withName: "htKGYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGYDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softShaftClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKGYGrass(on root: SCNNode) {
        if root.childNode(withName: "htKGYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGYGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softShaftClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKGYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKGYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGYButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softShaftClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGYStone(on root: SCNNode) {
        if root.childNode(withName: "htKGYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGYStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softShaftClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKGYSoil(on root: SCNNode) {
        if root.childNode(withName: "htKGYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGYSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softShaftClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGYCloth(on root: SCNNode) {
        if root.childNode(withName: "htKGYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGYCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softShaftClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGYBase(on root: SCNNode) {
        if root.childNode(withName: "htKGYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGYBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softShaftClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGYShadow(on root: SCNNode) {
        if root.childNode(withName: "htKGYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGYShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softShaftClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShaftClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
