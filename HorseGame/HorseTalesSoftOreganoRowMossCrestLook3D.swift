import SceneKit
import UIKit

/// Soft HT SoftOreganoRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOreganoRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAHEBlooms(on: root)
        addAHEStems(on: root)
        addAHELeaves(on: root)
        addAHEBees(on: root)
        addAHEDew(on: root)
        addAHEGrass(on: root)
        addAHEButterfly(on: root)
        addAHEStone(on: root)
        addAHESoil(on: root)
        addAHECloth(on: root)
        addAHEBase(on: root)
        addAHEShadow(on: root)
        polishSoftOreganoRowMossCrestMaterials(on: root)
    }

    private static func addAHEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAHEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHEBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softOreganoRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHEStems(on root: SCNNode) {
        if root.childNode(withName: "htAHEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHEStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softOreganoRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAHELeaves(on root: SCNNode) {
        if root.childNode(withName: "htAHELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHELeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softOreganoRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAHEBees(on root: SCNNode) {
        if root.childNode(withName: "htAHEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHEBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softOreganoRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHEDew(on root: SCNNode) {
        if root.childNode(withName: "htAHEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHEDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softOreganoRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAHEGrass(on root: SCNNode) {
        if root.childNode(withName: "htAHEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHEGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softOreganoRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAHEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAHEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHEButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softOreganoRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHEStone(on root: SCNNode) {
        if root.childNode(withName: "htAHEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHEStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softOreganoRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAHESoil(on root: SCNNode) {
        if root.childNode(withName: "htAHESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHESoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOreganoRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHECloth(on root: SCNNode) {
        if root.childNode(withName: "htAHECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHECloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOreganoRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHEBase(on root: SCNNode) {
        if root.childNode(withName: "htAHEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHEBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOreganoRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHEShadow(on root: SCNNode) {
        if root.childNode(withName: "htAHEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHEShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOreganoRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOreganoRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
