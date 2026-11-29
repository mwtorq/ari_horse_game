import SceneKit
import UIKit

/// Soft HT SoftCiderMugMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCiderMugMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addApiBlooms(on: root)
        addApiStems(on: root)
        addApiLeaves(on: root)
        addApiBees(on: root)
        addApiDew(on: root)
        addApiGrass(on: root)
        addApiButterfly(on: root)
        addApiStone(on: root)
        addApiSoil(on: root)
        addApiCloth(on: root)
        addApiBase(on: root)
        addApiShadow(on: root)
        polishSoftCiderMugMossCrestMaterials(on: root)
    }

    private static func addApiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htApiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htApiBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCiderMugMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addApiStems(on root: SCNNode) {
        if root.childNode(withName: "htApiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htApiStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCiderMugMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addApiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htApiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htApiLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCiderMugMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addApiBees(on root: SCNNode) {
        if root.childNode(withName: "htApiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htApiBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCiderMugMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addApiDew(on root: SCNNode) {
        if root.childNode(withName: "htApiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htApiDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCiderMugMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addApiGrass(on root: SCNNode) {
        if root.childNode(withName: "htApiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htApiGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCiderMugMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addApiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htApiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htApiButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCiderMugMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addApiStone(on root: SCNNode) {
        if root.childNode(withName: "htApiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htApiStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCiderMugMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addApiSoil(on root: SCNNode) {
        if root.childNode(withName: "htApiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htApiSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCiderMugMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addApiCloth(on root: SCNNode) {
        if root.childNode(withName: "htApiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htApiCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCiderMugMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addApiBase(on root: SCNNode) {
        if root.childNode(withName: "htApiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htApiBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCiderMugMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addApiShadow(on root: SCNNode) {
        if root.childNode(withName: "htApiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htApiShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCiderMugMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCiderMugMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
