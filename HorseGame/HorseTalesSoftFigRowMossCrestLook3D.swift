import SceneKit
import UIKit

/// Soft HT SoftFigRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFigRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAKEBlooms(on: root)
        addAKEStems(on: root)
        addAKELeaves(on: root)
        addAKEBees(on: root)
        addAKEDew(on: root)
        addAKEGrass(on: root)
        addAKEButterfly(on: root)
        addAKEStone(on: root)
        addAKESoil(on: root)
        addAKECloth(on: root)
        addAKEBase(on: root)
        addAKEShadow(on: root)
        polishSoftFigRowMossCrestMaterials(on: root)
    }

    private static func addAKEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAKEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKEBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softFigRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKEStems(on root: SCNNode) {
        if root.childNode(withName: "htAKEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKEStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softFigRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAKELeaves(on root: SCNNode) {
        if root.childNode(withName: "htAKELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKELeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softFigRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAKEBees(on root: SCNNode) {
        if root.childNode(withName: "htAKEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKEBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softFigRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKEDew(on root: SCNNode) {
        if root.childNode(withName: "htAKEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKEDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softFigRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAKEGrass(on root: SCNNode) {
        if root.childNode(withName: "htAKEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKEGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softFigRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAKEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAKEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKEButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softFigRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKEStone(on root: SCNNode) {
        if root.childNode(withName: "htAKEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKEStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softFigRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAKESoil(on root: SCNNode) {
        if root.childNode(withName: "htAKESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKESoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFigRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKECloth(on root: SCNNode) {
        if root.childNode(withName: "htAKECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKECloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFigRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKEBase(on root: SCNNode) {
        if root.childNode(withName: "htAKEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKEBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFigRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKEShadow(on root: SCNNode) {
        if root.childNode(withName: "htAKEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKEShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFigRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFigRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
