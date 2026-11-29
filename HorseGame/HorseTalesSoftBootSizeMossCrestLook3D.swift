import SceneKit
import UIKit

/// Soft HT SoftBootSizeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootSizeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBEEBlooms(on: root)
        addBEEStems(on: root)
        addBEELeaves(on: root)
        addBEEBees(on: root)
        addBEEDew(on: root)
        addBEEGrass(on: root)
        addBEEButterfly(on: root)
        addBEEStone(on: root)
        addBEESoil(on: root)
        addBEECloth(on: root)
        addBEEBase(on: root)
        addBEEShadow(on: root)
        polishSoftBootSizeMossCrestMaterials(on: root)
    }

    private static func addBEEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBEEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEEBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootSizeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEEStems(on root: SCNNode) {
        if root.childNode(withName: "htBEEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEEStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootSizeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBEELeaves(on root: SCNNode) {
        if root.childNode(withName: "htBEELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEELeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootSizeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBEEBees(on root: SCNNode) {
        if root.childNode(withName: "htBEEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEEBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootSizeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEEDew(on root: SCNNode) {
        if root.childNode(withName: "htBEEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEEDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootSizeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBEEGrass(on root: SCNNode) {
        if root.childNode(withName: "htBEEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEEGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootSizeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBEEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBEEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEEButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootSizeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEEStone(on root: SCNNode) {
        if root.childNode(withName: "htBEEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEEStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootSizeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBEESoil(on root: SCNNode) {
        if root.childNode(withName: "htBEESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEESoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBootSizeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEECloth(on root: SCNNode) {
        if root.childNode(withName: "htBEECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEECloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBootSizeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEEBase(on root: SCNNode) {
        if root.childNode(withName: "htBEEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEEBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBootSizeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEEShadow(on root: SCNNode) {
        if root.childNode(withName: "htBEEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEEShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBootSizeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootSizeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
