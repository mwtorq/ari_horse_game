import SceneKit
import UIKit

/// Soft HT SoftWashMittMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWashMittMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBCEBlooms(on: root)
        addBCEStems(on: root)
        addBCELeaves(on: root)
        addBCEBees(on: root)
        addBCEDew(on: root)
        addBCEGrass(on: root)
        addBCEButterfly(on: root)
        addBCEStone(on: root)
        addBCESoil(on: root)
        addBCECloth(on: root)
        addBCEBase(on: root)
        addBCEShadow(on: root)
        polishSoftWashMittMossCrestMaterials(on: root)
    }

    private static func addBCEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBCEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCEBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softWashMittMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCEStems(on root: SCNNode) {
        if root.childNode(withName: "htBCEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCEStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softWashMittMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBCELeaves(on root: SCNNode) {
        if root.childNode(withName: "htBCELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCELeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softWashMittMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBCEBees(on root: SCNNode) {
        if root.childNode(withName: "htBCEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCEBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softWashMittMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCEDew(on root: SCNNode) {
        if root.childNode(withName: "htBCEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCEDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softWashMittMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBCEGrass(on root: SCNNode) {
        if root.childNode(withName: "htBCEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCEGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softWashMittMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBCEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBCEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCEButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softWashMittMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCEStone(on root: SCNNode) {
        if root.childNode(withName: "htBCEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCEStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softWashMittMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBCESoil(on root: SCNNode) {
        if root.childNode(withName: "htBCESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCESoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWashMittMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCECloth(on root: SCNNode) {
        if root.childNode(withName: "htBCECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCECloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWashMittMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCEBase(on root: SCNNode) {
        if root.childNode(withName: "htBCEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCEBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWashMittMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCEShadow(on root: SCNNode) {
        if root.childNode(withName: "htBCEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCEShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWashMittMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWashMittMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
