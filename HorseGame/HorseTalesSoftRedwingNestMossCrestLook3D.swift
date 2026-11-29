import SceneKit
import UIKit

/// Soft HT SoftRedwingNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRedwingNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBHXBlooms(on: root)
        addBHXStems(on: root)
        addBHXLeaves(on: root)
        addBHXBees(on: root)
        addBHXDew(on: root)
        addBHXGrass(on: root)
        addBHXButterfly(on: root)
        addBHXStone(on: root)
        addBHXSoil(on: root)
        addBHXCloth(on: root)
        addBHXBase(on: root)
        addBHXShadow(on: root)
        polishSoftRedwingNestMossCrestMaterials(on: root)
    }

    private static func addBHXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBHXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHXBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softRedwingNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHXStems(on root: SCNNode) {
        if root.childNode(withName: "htBHXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHXStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softRedwingNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBHXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBHXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHXLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softRedwingNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBHXBees(on root: SCNNode) {
        if root.childNode(withName: "htBHXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHXBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softRedwingNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHXDew(on root: SCNNode) {
        if root.childNode(withName: "htBHXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHXDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softRedwingNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBHXGrass(on root: SCNNode) {
        if root.childNode(withName: "htBHXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHXGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softRedwingNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBHXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBHXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHXButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softRedwingNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHXStone(on root: SCNNode) {
        if root.childNode(withName: "htBHXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHXStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softRedwingNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBHXSoil(on root: SCNNode) {
        if root.childNode(withName: "htBHXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHXSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRedwingNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHXCloth(on root: SCNNode) {
        if root.childNode(withName: "htBHXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHXCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRedwingNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHXBase(on root: SCNNode) {
        if root.childNode(withName: "htBHXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHXBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRedwingNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHXShadow(on root: SCNNode) {
        if root.childNode(withName: "htBHXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHXShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRedwingNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRedwingNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
