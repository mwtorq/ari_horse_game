import SceneKit
import UIKit

/// Soft HT SoftCutbackPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCutbackPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBUHBlooms(on: root)
        addBUHStems(on: root)
        addBUHLeaves(on: root)
        addBUHBees(on: root)
        addBUHDew(on: root)
        addBUHGrass(on: root)
        addBUHButterfly(on: root)
        addBUHStone(on: root)
        addBUHSoil(on: root)
        addBUHCloth(on: root)
        addBUHBase(on: root)
        addBUHShadow(on: root)
        polishSoftCutbackPadMossCrestMaterials(on: root)
    }

    private static func addBUHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBUHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCutbackPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUHStems(on root: SCNNode) {
        if root.childNode(withName: "htBUHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCutbackPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBUHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBUHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCutbackPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBUHBees(on root: SCNNode) {
        if root.childNode(withName: "htBUHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCutbackPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUHDew(on root: SCNNode) {
        if root.childNode(withName: "htBUHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCutbackPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBUHGrass(on root: SCNNode) {
        if root.childNode(withName: "htBUHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCutbackPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBUHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBUHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCutbackPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUHStone(on root: SCNNode) {
        if root.childNode(withName: "htBUHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCutbackPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBUHSoil(on root: SCNNode) {
        if root.childNode(withName: "htBUHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCutbackPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUHCloth(on root: SCNNode) {
        if root.childNode(withName: "htBUHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCutbackPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUHBase(on root: SCNNode) {
        if root.childNode(withName: "htBUHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCutbackPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUHShadow(on root: SCNNode) {
        if root.childNode(withName: "htBUHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCutbackPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCutbackPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
