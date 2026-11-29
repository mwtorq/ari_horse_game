import SceneKit
import UIKit

/// Soft HT SnowdropDrift accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSnowdropDriftLook3D {

    static func applyAll(on root: SCNNode) {
        addSndBlooms(on: root)
        addSndStems(on: root)
        addSndLeaves(on: root)
        addSndBees(on: root)
        addSndDew(on: root)
        addSndGrass(on: root)
        addSndButterfly(on: root)
        addSndStone(on: root)
        addSndSoil(on: root)
        addSndCloth(on: root)
        addSndBase(on: root)
        addSndShadow(on: root)
        polishSnowdropDriftMaterials(on: root)
    }

    private static func addSndBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSndBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSndBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.snowdropDriftBloom(index: i)
            b.position = SCNVector3(p.x + 0.6 + Float(i % 4) * 0.12, 0.1, p.z + -0.5 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSndStems(on root: SCNNode) {
        if root.childNode(withName: "htSndStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSndStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.snowdropDriftStem(index: i)
            st.position = SCNVector3(p.x + 0.6 + Float(i % 4) * 0.12, 0.05, p.z + -0.5 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSndLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSndLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSndLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.snowdropDriftLeaf(index: i)
            l.position = SCNVector3(p.x + 0.5499999999999999 + Float(i) * 0.12, 0.13, p.z + -0.55)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSndBees(on root: SCNNode) {
        if root.childNode(withName: "htSndBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSndBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.snowdropDriftBee(index: i)
            b.position = SCNVector3(p.x + 0.7 + Float(i) * 0.12, 0.18, p.z + -0.4)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSndDew(on root: SCNNode) {
        if root.childNode(withName: "htSndDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSndDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.snowdropDriftDew(index: i)
            d.position = SCNVector3(p.x + 0.65 + Float(i) * 0.08, 0.06, p.z + -0.45)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSndGrass(on root: SCNNode) {
        if root.childNode(withName: "htSndGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSndGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.snowdropDriftGrass(index: i)
            g.position = SCNVector3(p.x + 0.5 + Float(i) * 0.1, 0.12000000000000001, p.z + -0.6)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSndButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSndButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSndButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.snowdropDriftButterfly(index: i)
            b.position = SCNVector3(p.x + 0.75 + Float(i) * 0.2, 0.24, p.z + -0.35)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSndStone(on root: SCNNode) {
        if root.childNode(withName: "htSndStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSndStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.snowdropDriftStone(index: i)
            st.position = SCNVector3(p.x + 0.44999999999999996 + Float(i) * 0.18, 0.05, p.z + -0.35)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSndSoil(on root: SCNNode) {
        if root.childNode(withName: "htSndSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSndSoil"
        let p = WorldCoords3D.place(.forest)
        let so = GeometryKit3D.snowdropDriftSoil()
        so.position = SCNVector3(p.x + 0.75, 0.03, p.z + -0.45)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addSndCloth(on root: SCNNode) {
        if root.childNode(withName: "htSndCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSndCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.snowdropDriftCloth()
        c.position = SCNVector3(p.x + 0.75, 0.04, p.z + -0.45)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addSndBase(on root: SCNNode) {
        if root.childNode(withName: "htSndBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSndBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.snowdropDriftBase()
        b.position = SCNVector3(p.x + 0.75, 0.01, p.z + -0.45)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addSndShadow(on root: SCNNode) {
        if root.childNode(withName: "htSndShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSndShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.snowdropDriftShadow()
        sh.position = SCNVector3(p.x + 0.75, 0.005, p.z + -0.45)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishSnowdropDriftMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
