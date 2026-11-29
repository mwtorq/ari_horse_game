import SceneKit
import UIKit

/// Soft HT SoftCarobRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCarobRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addANEBlooms(on: root)
        addANEStems(on: root)
        addANELeaves(on: root)
        addANEBees(on: root)
        addANEDew(on: root)
        addANEGrass(on: root)
        addANEButterfly(on: root)
        addANEStone(on: root)
        addANESoil(on: root)
        addANECloth(on: root)
        addANEBase(on: root)
        addANEShadow(on: root)
        polishSoftCarobRowMossCrestMaterials(on: root)
    }

    private static func addANEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htANEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANEBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCarobRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANEStems(on root: SCNNode) {
        if root.childNode(withName: "htANEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANEStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCarobRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addANELeaves(on root: SCNNode) {
        if root.childNode(withName: "htANELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANELeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCarobRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addANEBees(on root: SCNNode) {
        if root.childNode(withName: "htANEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANEBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCarobRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANEDew(on root: SCNNode) {
        if root.childNode(withName: "htANEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANEDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCarobRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addANEGrass(on root: SCNNode) {
        if root.childNode(withName: "htANEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANEGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCarobRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addANEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htANEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANEButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCarobRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANEStone(on root: SCNNode) {
        if root.childNode(withName: "htANEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANEStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCarobRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addANESoil(on root: SCNNode) {
        if root.childNode(withName: "htANESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANESoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCarobRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANECloth(on root: SCNNode) {
        if root.childNode(withName: "htANECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANECloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCarobRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANEBase(on root: SCNNode) {
        if root.childNode(withName: "htANEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANEBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCarobRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANEShadow(on root: SCNNode) {
        if root.childNode(withName: "htANEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANEShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCarobRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCarobRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
