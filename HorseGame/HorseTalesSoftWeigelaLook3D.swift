import SceneKit
import UIKit

/// Soft HT SoftWeigela accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWeigelaLook3D {

    static func applyAll(on root: SCNNode) {
        addWglBlooms(on: root)
        addWglStems(on: root)
        addWglLeaves(on: root)
        addWglBees(on: root)
        addWglDew(on: root)
        addWglGrass(on: root)
        addWglButterfly(on: root)
        addWglStone(on: root)
        addWglSoil(on: root)
        addWglCloth(on: root)
        addWglBase(on: root)
        addWglShadow(on: root)
        polishSoftWeigelaMaterials(on: root)
    }

    private static func addWglBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWglBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWglBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWeigelaBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWglStems(on root: SCNNode) {
        if root.childNode(withName: "htWglStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWglStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWeigelaStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWglLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWglLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWglLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWeigelaLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWglBees(on root: SCNNode) {
        if root.childNode(withName: "htWglBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWglBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWeigelaBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWglDew(on root: SCNNode) {
        if root.childNode(withName: "htWglDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWglDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWeigelaDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWglGrass(on root: SCNNode) {
        if root.childNode(withName: "htWglGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWglGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWeigelaGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWglButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWglButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWglButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWeigelaButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWglStone(on root: SCNNode) {
        if root.childNode(withName: "htWglStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWglStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWeigelaStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWglSoil(on root: SCNNode) {
        if root.childNode(withName: "htWglSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWglSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWeigelaSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWglCloth(on root: SCNNode) {
        if root.childNode(withName: "htWglCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWglCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWeigelaCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWglBase(on root: SCNNode) {
        if root.childNode(withName: "htWglBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWglBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWeigelaBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWglShadow(on root: SCNNode) {
        if root.childNode(withName: "htWglShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWglShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWeigelaShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWeigelaMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
