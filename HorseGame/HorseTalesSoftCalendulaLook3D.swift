import SceneKit
import UIKit

/// Soft HT SoftCalendula accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCalendulaLook3D {

    static func applyAll(on root: SCNNode) {
        addClnBlooms(on: root)
        addClnStems(on: root)
        addClnLeaves(on: root)
        addClnBees(on: root)
        addClnDew(on: root)
        addClnGrass(on: root)
        addClnButterfly(on: root)
        addClnStone(on: root)
        addClnSoil(on: root)
        addClnCloth(on: root)
        addClnBase(on: root)
        addClnShadow(on: root)
        polishSoftCalendulaMaterials(on: root)
    }

    private static func addClnBlooms(on root: SCNNode) {
        if root.childNode(withName: "htClnBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClnBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCalendulaBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addClnStems(on root: SCNNode) {
        if root.childNode(withName: "htClnStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClnStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCalendulaStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addClnLeaves(on root: SCNNode) {
        if root.childNode(withName: "htClnLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClnLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCalendulaLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addClnBees(on root: SCNNode) {
        if root.childNode(withName: "htClnBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClnBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCalendulaBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addClnDew(on root: SCNNode) {
        if root.childNode(withName: "htClnDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClnDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCalendulaDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addClnGrass(on root: SCNNode) {
        if root.childNode(withName: "htClnGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClnGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCalendulaGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addClnButterfly(on root: SCNNode) {
        if root.childNode(withName: "htClnButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClnButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCalendulaButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addClnStone(on root: SCNNode) {
        if root.childNode(withName: "htClnStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClnStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCalendulaStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addClnSoil(on root: SCNNode) {
        if root.childNode(withName: "htClnSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClnSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCalendulaSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addClnCloth(on root: SCNNode) {
        if root.childNode(withName: "htClnCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClnCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCalendulaCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addClnBase(on root: SCNNode) {
        if root.childNode(withName: "htClnBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClnBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCalendulaBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addClnShadow(on root: SCNNode) {
        if root.childNode(withName: "htClnShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClnShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCalendulaShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCalendulaMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
