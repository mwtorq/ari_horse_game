import SceneKit
import UIKit

/// Soft HT SoftPegboardHookMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPegboardHookMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCYEBlooms(on: root)
        addCYEStems(on: root)
        addCYELeaves(on: root)
        addCYEBees(on: root)
        addCYEDew(on: root)
        addCYEGrass(on: root)
        addCYEButterfly(on: root)
        addCYEStone(on: root)
        addCYESoil(on: root)
        addCYECloth(on: root)
        addCYEBase(on: root)
        addCYEShadow(on: root)
        polishSoftPegboardHookMossCrestMaterials(on: root)
    }

    private static func addCYEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCYEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYEBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPegboardHookMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYEStems(on root: SCNNode) {
        if root.childNode(withName: "htCYEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYEStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPegboardHookMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCYELeaves(on root: SCNNode) {
        if root.childNode(withName: "htCYELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYELeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPegboardHookMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCYEBees(on root: SCNNode) {
        if root.childNode(withName: "htCYEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYEBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPegboardHookMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYEDew(on root: SCNNode) {
        if root.childNode(withName: "htCYEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYEDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPegboardHookMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCYEGrass(on root: SCNNode) {
        if root.childNode(withName: "htCYEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYEGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPegboardHookMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCYEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCYEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYEButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPegboardHookMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYEStone(on root: SCNNode) {
        if root.childNode(withName: "htCYEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYEStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPegboardHookMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCYESoil(on root: SCNNode) {
        if root.childNode(withName: "htCYESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYESoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPegboardHookMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYECloth(on root: SCNNode) {
        if root.childNode(withName: "htCYECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYECloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPegboardHookMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYEBase(on root: SCNNode) {
        if root.childNode(withName: "htCYEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYEBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPegboardHookMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYEShadow(on root: SCNNode) {
        if root.childNode(withName: "htCYEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYEShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPegboardHookMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPegboardHookMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
