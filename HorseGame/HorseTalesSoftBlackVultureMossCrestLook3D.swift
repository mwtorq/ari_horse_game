import SceneKit
import UIKit

/// Soft HT SoftBlackVultureMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlackVultureMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBKEBlooms(on: root)
        addBKEStems(on: root)
        addBKELeaves(on: root)
        addBKEBees(on: root)
        addBKEDew(on: root)
        addBKEGrass(on: root)
        addBKEButterfly(on: root)
        addBKEStone(on: root)
        addBKESoil(on: root)
        addBKECloth(on: root)
        addBKEBase(on: root)
        addBKEShadow(on: root)
        polishSoftBlackVultureMossCrestMaterials(on: root)
    }

    private static func addBKEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBKEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKEBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlackVultureMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKEStems(on root: SCNNode) {
        if root.childNode(withName: "htBKEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKEStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlackVultureMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBKELeaves(on root: SCNNode) {
        if root.childNode(withName: "htBKELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKELeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlackVultureMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBKEBees(on root: SCNNode) {
        if root.childNode(withName: "htBKEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKEBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlackVultureMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKEDew(on root: SCNNode) {
        if root.childNode(withName: "htBKEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKEDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlackVultureMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBKEGrass(on root: SCNNode) {
        if root.childNode(withName: "htBKEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKEGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlackVultureMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBKEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBKEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKEButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlackVultureMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKEStone(on root: SCNNode) {
        if root.childNode(withName: "htBKEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKEStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlackVultureMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBKESoil(on root: SCNNode) {
        if root.childNode(withName: "htBKESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKESoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBlackVultureMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKECloth(on root: SCNNode) {
        if root.childNode(withName: "htBKECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKECloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBlackVultureMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKEBase(on root: SCNNode) {
        if root.childNode(withName: "htBKEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKEBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBlackVultureMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKEShadow(on root: SCNNode) {
        if root.childNode(withName: "htBKEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKEShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBlackVultureMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlackVultureMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
