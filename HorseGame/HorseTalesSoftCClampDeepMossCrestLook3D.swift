import SceneKit
import UIKit

/// Soft HT SoftCClampDeepMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCClampDeepMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEHEBlooms(on: root)
        addEHEStems(on: root)
        addEHELeaves(on: root)
        addEHEBees(on: root)
        addEHEDew(on: root)
        addEHEGrass(on: root)
        addEHEButterfly(on: root)
        addEHEStone(on: root)
        addEHESoil(on: root)
        addEHECloth(on: root)
        addEHEBase(on: root)
        addEHEShadow(on: root)
        polishSoftCClampDeepMossCrestMaterials(on: root)
    }

    private static func addEHEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEHEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHEBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCClampDeepMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHEStems(on root: SCNNode) {
        if root.childNode(withName: "htEHEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHEStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCClampDeepMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEHELeaves(on root: SCNNode) {
        if root.childNode(withName: "htEHELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHELeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCClampDeepMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEHEBees(on root: SCNNode) {
        if root.childNode(withName: "htEHEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHEBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCClampDeepMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHEDew(on root: SCNNode) {
        if root.childNode(withName: "htEHEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHEDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCClampDeepMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEHEGrass(on root: SCNNode) {
        if root.childNode(withName: "htEHEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHEGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCClampDeepMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEHEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEHEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHEButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCClampDeepMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHEStone(on root: SCNNode) {
        if root.childNode(withName: "htEHEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHEStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCClampDeepMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEHESoil(on root: SCNNode) {
        if root.childNode(withName: "htEHESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHESoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCClampDeepMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHECloth(on root: SCNNode) {
        if root.childNode(withName: "htEHECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHECloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCClampDeepMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHEBase(on root: SCNNode) {
        if root.childNode(withName: "htEHEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHEBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCClampDeepMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHEShadow(on root: SCNNode) {
        if root.childNode(withName: "htEHEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHEShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCClampDeepMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCClampDeepMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
