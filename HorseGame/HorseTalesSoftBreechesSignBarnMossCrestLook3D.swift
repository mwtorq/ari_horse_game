import SceneKit
import UIKit

/// Soft HT SoftBreechesSignBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBreechesSignBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIIEBlooms(on: root)
        addIIEStems(on: root)
        addIIELeaves(on: root)
        addIIEBees(on: root)
        addIIEDew(on: root)
        addIIEGrass(on: root)
        addIIEButterfly(on: root)
        addIIEStone(on: root)
        addIIESoil(on: root)
        addIIECloth(on: root)
        addIIEBase(on: root)
        addIIEShadow(on: root)
        polishSoftBreechesSignBarnMossCrestMaterials(on: root)
    }

    private static func addIIEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIIEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIEBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBreechesSignBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIEStems(on root: SCNNode) {
        if root.childNode(withName: "htIIEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIEStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBreechesSignBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIIELeaves(on root: SCNNode) {
        if root.childNode(withName: "htIIELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIELeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBreechesSignBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIIEBees(on root: SCNNode) {
        if root.childNode(withName: "htIIEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIEBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBreechesSignBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIEDew(on root: SCNNode) {
        if root.childNode(withName: "htIIEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIEDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBreechesSignBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIIEGrass(on root: SCNNode) {
        if root.childNode(withName: "htIIEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIEGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBreechesSignBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIIEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIIEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIEButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBreechesSignBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIEStone(on root: SCNNode) {
        if root.childNode(withName: "htIIEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIEStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBreechesSignBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIIESoil(on root: SCNNode) {
        if root.childNode(withName: "htIIESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIESoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBreechesSignBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIECloth(on root: SCNNode) {
        if root.childNode(withName: "htIIECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIECloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBreechesSignBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIEBase(on root: SCNNode) {
        if root.childNode(withName: "htIIEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIEBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBreechesSignBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIEShadow(on root: SCNNode) {
        if root.childNode(withName: "htIIEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIEShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBreechesSignBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBreechesSignBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
