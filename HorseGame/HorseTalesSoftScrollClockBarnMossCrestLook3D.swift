import SceneKit
import UIKit

/// Soft HT SoftScrollClockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScrollClockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJJEBlooms(on: root)
        addJJEStems(on: root)
        addJJELeaves(on: root)
        addJJEBees(on: root)
        addJJEDew(on: root)
        addJJEGrass(on: root)
        addJJEButterfly(on: root)
        addJJEStone(on: root)
        addJJESoil(on: root)
        addJJECloth(on: root)
        addJJEBase(on: root)
        addJJEShadow(on: root)
        polishSoftScrollClockBarnMossCrestMaterials(on: root)
    }

    private static func addJJEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJJEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJEBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softScrollClockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJEStems(on root: SCNNode) {
        if root.childNode(withName: "htJJEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJEStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softScrollClockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJJELeaves(on root: SCNNode) {
        if root.childNode(withName: "htJJELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJELeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softScrollClockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJJEBees(on root: SCNNode) {
        if root.childNode(withName: "htJJEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJEBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softScrollClockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJEDew(on root: SCNNode) {
        if root.childNode(withName: "htJJEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJEDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softScrollClockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJJEGrass(on root: SCNNode) {
        if root.childNode(withName: "htJJEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJEGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softScrollClockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJJEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJJEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJEButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softScrollClockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJEStone(on root: SCNNode) {
        if root.childNode(withName: "htJJEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJEStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softScrollClockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJJESoil(on root: SCNNode) {
        if root.childNode(withName: "htJJESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJESoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScrollClockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJECloth(on root: SCNNode) {
        if root.childNode(withName: "htJJECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJECloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScrollClockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJEBase(on root: SCNNode) {
        if root.childNode(withName: "htJJEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJEBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScrollClockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJEShadow(on root: SCNNode) {
        if root.childNode(withName: "htJJEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJEShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScrollClockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScrollClockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
