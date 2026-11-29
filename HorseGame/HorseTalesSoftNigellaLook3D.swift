import SceneKit
import UIKit

/// Soft HT SoftNigella accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNigellaLook3D {

    static func applyAll(on root: SCNNode) {
        addSngBlooms(on: root)
        addSngStems(on: root)
        addSngLeaves(on: root)
        addSngBees(on: root)
        addSngDew(on: root)
        addSngGrass(on: root)
        addSngButterfly(on: root)
        addSngStone(on: root)
        addSngSoil(on: root)
        addSngCloth(on: root)
        addSngBase(on: root)
        addSngShadow(on: root)
        polishSoftNigellaMaterials(on: root)
    }

    private static func addSngBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSngBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSngBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softNigellaBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSngStems(on root: SCNNode) {
        if root.childNode(withName: "htSngStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSngStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softNigellaStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSngLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSngLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSngLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softNigellaLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSngBees(on root: SCNNode) {
        if root.childNode(withName: "htSngBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSngBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softNigellaBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSngDew(on root: SCNNode) {
        if root.childNode(withName: "htSngDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSngDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softNigellaDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSngGrass(on root: SCNNode) {
        if root.childNode(withName: "htSngGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSngGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softNigellaGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSngButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSngButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSngButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softNigellaButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSngStone(on root: SCNNode) {
        if root.childNode(withName: "htSngStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSngStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softNigellaStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSngSoil(on root: SCNNode) {
        if root.childNode(withName: "htSngSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSngSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNigellaSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSngCloth(on root: SCNNode) {
        if root.childNode(withName: "htSngCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSngCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNigellaCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSngBase(on root: SCNNode) {
        if root.childNode(withName: "htSngBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSngBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNigellaBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSngShadow(on root: SCNNode) {
        if root.childNode(withName: "htSngShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSngShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNigellaShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNigellaMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
