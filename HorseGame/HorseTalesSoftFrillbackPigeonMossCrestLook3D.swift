import SceneKit
import UIKit

/// Soft HT SoftFrillbackPigeonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFrillbackPigeonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBPABlooms(on: root)
        addBPAStems(on: root)
        addBPALeaves(on: root)
        addBPABees(on: root)
        addBPADew(on: root)
        addBPAGrass(on: root)
        addBPAButterfly(on: root)
        addBPAStone(on: root)
        addBPASoil(on: root)
        addBPACloth(on: root)
        addBPABase(on: root)
        addBPAShadow(on: root)
        polishSoftFrillbackPigeonMossCrestMaterials(on: root)
    }

    private static func addBPABlooms(on root: SCNNode) {
        if root.childNode(withName: "htBPABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPABlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFrillbackPigeonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPAStems(on root: SCNNode) {
        if root.childNode(withName: "htBPAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPAStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFrillbackPigeonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBPALeaves(on root: SCNNode) {
        if root.childNode(withName: "htBPALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPALeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFrillbackPigeonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBPABees(on root: SCNNode) {
        if root.childNode(withName: "htBPABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPABees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFrillbackPigeonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPADew(on root: SCNNode) {
        if root.childNode(withName: "htBPADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPADew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFrillbackPigeonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBPAGrass(on root: SCNNode) {
        if root.childNode(withName: "htBPAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPAGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFrillbackPigeonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBPAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBPAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPAButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFrillbackPigeonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPAStone(on root: SCNNode) {
        if root.childNode(withName: "htBPAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPAStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFrillbackPigeonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBPASoil(on root: SCNNode) {
        if root.childNode(withName: "htBPASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPASoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFrillbackPigeonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPACloth(on root: SCNNode) {
        if root.childNode(withName: "htBPACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPACloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFrillbackPigeonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPABase(on root: SCNNode) {
        if root.childNode(withName: "htBPABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPABase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFrillbackPigeonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPAShadow(on root: SCNNode) {
        if root.childNode(withName: "htBPAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPAShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFrillbackPigeonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFrillbackPigeonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
