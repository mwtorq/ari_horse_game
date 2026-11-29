import SceneKit
import UIKit

/// Soft HT SoftBarnCatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnCatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBGEBlooms(on: root)
        addBGEStems(on: root)
        addBGELeaves(on: root)
        addBGEBees(on: root)
        addBGEDew(on: root)
        addBGEGrass(on: root)
        addBGEButterfly(on: root)
        addBGEStone(on: root)
        addBGESoil(on: root)
        addBGECloth(on: root)
        addBGEBase(on: root)
        addBGEShadow(on: root)
        polishSoftBarnCatMossCrestMaterials(on: root)
    }

    private static func addBGEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBGEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGEBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnCatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGEStems(on root: SCNNode) {
        if root.childNode(withName: "htBGEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGEStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnCatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBGELeaves(on root: SCNNode) {
        if root.childNode(withName: "htBGELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGELeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnCatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBGEBees(on root: SCNNode) {
        if root.childNode(withName: "htBGEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGEBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnCatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGEDew(on root: SCNNode) {
        if root.childNode(withName: "htBGEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGEDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnCatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBGEGrass(on root: SCNNode) {
        if root.childNode(withName: "htBGEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGEGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnCatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBGEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBGEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGEButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnCatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGEStone(on root: SCNNode) {
        if root.childNode(withName: "htBGEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGEStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnCatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBGESoil(on root: SCNNode) {
        if root.childNode(withName: "htBGESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGESoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBarnCatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGECloth(on root: SCNNode) {
        if root.childNode(withName: "htBGECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGECloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBarnCatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGEBase(on root: SCNNode) {
        if root.childNode(withName: "htBGEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGEBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBarnCatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGEShadow(on root: SCNNode) {
        if root.childNode(withName: "htBGEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGEShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBarnCatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnCatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
