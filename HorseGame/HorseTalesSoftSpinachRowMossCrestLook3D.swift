import SceneKit
import UIKit

/// Soft HT SoftSpinachRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpinachRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAIEBlooms(on: root)
        addAIEStems(on: root)
        addAIELeaves(on: root)
        addAIEBees(on: root)
        addAIEDew(on: root)
        addAIEGrass(on: root)
        addAIEButterfly(on: root)
        addAIEStone(on: root)
        addAIESoil(on: root)
        addAIECloth(on: root)
        addAIEBase(on: root)
        addAIEShadow(on: root)
        polishSoftSpinachRowMossCrestMaterials(on: root)
    }

    private static func addAIEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAIEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIEBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpinachRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIEStems(on root: SCNNode) {
        if root.childNode(withName: "htAIEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIEStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpinachRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAIELeaves(on root: SCNNode) {
        if root.childNode(withName: "htAIELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIELeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpinachRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAIEBees(on root: SCNNode) {
        if root.childNode(withName: "htAIEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIEBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpinachRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIEDew(on root: SCNNode) {
        if root.childNode(withName: "htAIEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIEDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpinachRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAIEGrass(on root: SCNNode) {
        if root.childNode(withName: "htAIEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIEGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpinachRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAIEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAIEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIEButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpinachRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIEStone(on root: SCNNode) {
        if root.childNode(withName: "htAIEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIEStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpinachRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAIESoil(on root: SCNNode) {
        if root.childNode(withName: "htAIESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIESoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSpinachRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIECloth(on root: SCNNode) {
        if root.childNode(withName: "htAIECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIECloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSpinachRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIEBase(on root: SCNNode) {
        if root.childNode(withName: "htAIEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIEBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSpinachRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIEShadow(on root: SCNNode) {
        if root.childNode(withName: "htAIEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIEShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSpinachRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpinachRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
