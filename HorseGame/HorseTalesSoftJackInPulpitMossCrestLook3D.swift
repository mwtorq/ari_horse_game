import SceneKit
import UIKit

/// Soft HT SoftJackInPulpitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJackInPulpitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRalBlooms(on: root)
        addRalStems(on: root)
        addRalLeaves(on: root)
        addRalBees(on: root)
        addRalDew(on: root)
        addRalGrass(on: root)
        addRalButterfly(on: root)
        addRalStone(on: root)
        addRalSoil(on: root)
        addRalCloth(on: root)
        addRalBase(on: root)
        addRalShadow(on: root)
        polishSoftJackInPulpitMossCrestMaterials(on: root)
    }

    private static func addRalBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRalBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRalBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softJackInPulpitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRalStems(on root: SCNNode) {
        if root.childNode(withName: "htRalStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRalStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softJackInPulpitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRalLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRalLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRalLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softJackInPulpitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRalBees(on root: SCNNode) {
        if root.childNode(withName: "htRalBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRalBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softJackInPulpitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRalDew(on root: SCNNode) {
        if root.childNode(withName: "htRalDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRalDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softJackInPulpitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRalGrass(on root: SCNNode) {
        if root.childNode(withName: "htRalGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRalGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softJackInPulpitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRalButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRalButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRalButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softJackInPulpitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRalStone(on root: SCNNode) {
        if root.childNode(withName: "htRalStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRalStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softJackInPulpitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRalSoil(on root: SCNNode) {
        if root.childNode(withName: "htRalSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRalSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJackInPulpitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRalCloth(on root: SCNNode) {
        if root.childNode(withName: "htRalCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRalCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJackInPulpitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRalBase(on root: SCNNode) {
        if root.childNode(withName: "htRalBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRalBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJackInPulpitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRalShadow(on root: SCNNode) {
        if root.childNode(withName: "htRalShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRalShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJackInPulpitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJackInPulpitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
