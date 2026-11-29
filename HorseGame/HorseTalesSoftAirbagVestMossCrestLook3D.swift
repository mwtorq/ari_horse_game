import SceneKit
import UIKit

/// Soft HT SoftAirbagVestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAirbagVestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBEYBlooms(on: root)
        addBEYStems(on: root)
        addBEYLeaves(on: root)
        addBEYBees(on: root)
        addBEYDew(on: root)
        addBEYGrass(on: root)
        addBEYButterfly(on: root)
        addBEYStone(on: root)
        addBEYSoil(on: root)
        addBEYCloth(on: root)
        addBEYBase(on: root)
        addBEYShadow(on: root)
        polishSoftAirbagVestMossCrestMaterials(on: root)
    }

    private static func addBEYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBEYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEYBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softAirbagVestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEYStems(on root: SCNNode) {
        if root.childNode(withName: "htBEYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEYStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softAirbagVestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBEYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBEYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEYLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softAirbagVestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBEYBees(on root: SCNNode) {
        if root.childNode(withName: "htBEYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEYBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softAirbagVestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEYDew(on root: SCNNode) {
        if root.childNode(withName: "htBEYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEYDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softAirbagVestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBEYGrass(on root: SCNNode) {
        if root.childNode(withName: "htBEYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEYGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softAirbagVestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBEYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBEYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEYButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softAirbagVestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEYStone(on root: SCNNode) {
        if root.childNode(withName: "htBEYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEYStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softAirbagVestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBEYSoil(on root: SCNNode) {
        if root.childNode(withName: "htBEYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEYSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAirbagVestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEYCloth(on root: SCNNode) {
        if root.childNode(withName: "htBEYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEYCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAirbagVestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEYBase(on root: SCNNode) {
        if root.childNode(withName: "htBEYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEYBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAirbagVestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEYShadow(on root: SCNNode) {
        if root.childNode(withName: "htBEYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEYShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAirbagVestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAirbagVestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
