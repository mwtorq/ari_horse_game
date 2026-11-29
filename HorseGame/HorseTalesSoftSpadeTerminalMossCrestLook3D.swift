import SceneKit
import UIKit

/// Soft HT SoftSpadeTerminalMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpadeTerminalMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEEEBlooms(on: root)
        addEEEStems(on: root)
        addEEELeaves(on: root)
        addEEEBees(on: root)
        addEEEDew(on: root)
        addEEEGrass(on: root)
        addEEEButterfly(on: root)
        addEEEStone(on: root)
        addEEESoil(on: root)
        addEEECloth(on: root)
        addEEEBase(on: root)
        addEEEShadow(on: root)
        polishSoftSpadeTerminalMossCrestMaterials(on: root)
    }

    private static func addEEEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEEEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEEBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpadeTerminalMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEEStems(on root: SCNNode) {
        if root.childNode(withName: "htEEEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEEStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpadeTerminalMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEEELeaves(on root: SCNNode) {
        if root.childNode(withName: "htEEELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEELeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpadeTerminalMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEEEBees(on root: SCNNode) {
        if root.childNode(withName: "htEEEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEEBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpadeTerminalMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEEDew(on root: SCNNode) {
        if root.childNode(withName: "htEEEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEEDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpadeTerminalMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEEEGrass(on root: SCNNode) {
        if root.childNode(withName: "htEEEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEEGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpadeTerminalMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEEEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEEEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEEButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpadeTerminalMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEEStone(on root: SCNNode) {
        if root.childNode(withName: "htEEEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEEStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpadeTerminalMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEEESoil(on root: SCNNode) {
        if root.childNode(withName: "htEEESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEESoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSpadeTerminalMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEECloth(on root: SCNNode) {
        if root.childNode(withName: "htEEECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEECloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSpadeTerminalMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEEBase(on root: SCNNode) {
        if root.childNode(withName: "htEEEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEEBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSpadeTerminalMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEEShadow(on root: SCNNode) {
        if root.childNode(withName: "htEEEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEEShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSpadeTerminalMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpadeTerminalMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
