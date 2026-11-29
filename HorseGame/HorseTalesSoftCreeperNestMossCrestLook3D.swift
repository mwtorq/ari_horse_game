import SceneKit
import UIKit

/// Soft HT SoftCreeperNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCreeperNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBIVBlooms(on: root)
        addBIVStems(on: root)
        addBIVLeaves(on: root)
        addBIVBees(on: root)
        addBIVDew(on: root)
        addBIVGrass(on: root)
        addBIVButterfly(on: root)
        addBIVStone(on: root)
        addBIVSoil(on: root)
        addBIVCloth(on: root)
        addBIVBase(on: root)
        addBIVShadow(on: root)
        polishSoftCreeperNestMossCrestMaterials(on: root)
    }

    private static func addBIVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBIVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIVBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCreeperNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIVStems(on root: SCNNode) {
        if root.childNode(withName: "htBIVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIVStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCreeperNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBIVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBIVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIVLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCreeperNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBIVBees(on root: SCNNode) {
        if root.childNode(withName: "htBIVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIVBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCreeperNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIVDew(on root: SCNNode) {
        if root.childNode(withName: "htBIVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIVDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCreeperNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBIVGrass(on root: SCNNode) {
        if root.childNode(withName: "htBIVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIVGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCreeperNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBIVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBIVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIVButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCreeperNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIVStone(on root: SCNNode) {
        if root.childNode(withName: "htBIVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIVStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCreeperNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBIVSoil(on root: SCNNode) {
        if root.childNode(withName: "htBIVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIVSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCreeperNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIVCloth(on root: SCNNode) {
        if root.childNode(withName: "htBIVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIVCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCreeperNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIVBase(on root: SCNNode) {
        if root.childNode(withName: "htBIVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIVBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCreeperNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIVShadow(on root: SCNNode) {
        if root.childNode(withName: "htBIVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIVShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCreeperNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCreeperNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
