import SceneKit
import UIKit

/// Soft HT SoftTickRemoverMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTickRemoverMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDTEBlooms(on: root)
        addDTEStems(on: root)
        addDTELeaves(on: root)
        addDTEBees(on: root)
        addDTEDew(on: root)
        addDTEGrass(on: root)
        addDTEButterfly(on: root)
        addDTEStone(on: root)
        addDTESoil(on: root)
        addDTECloth(on: root)
        addDTEBase(on: root)
        addDTEShadow(on: root)
        polishSoftTickRemoverMossCrestMaterials(on: root)
    }

    private static func addDTEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDTEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTEBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTickRemoverMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTEStems(on root: SCNNode) {
        if root.childNode(withName: "htDTEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTEStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTickRemoverMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDTELeaves(on root: SCNNode) {
        if root.childNode(withName: "htDTELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTELeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTickRemoverMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDTEBees(on root: SCNNode) {
        if root.childNode(withName: "htDTEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTEBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTickRemoverMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTEDew(on root: SCNNode) {
        if root.childNode(withName: "htDTEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTEDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTickRemoverMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDTEGrass(on root: SCNNode) {
        if root.childNode(withName: "htDTEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTEGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTickRemoverMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDTEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDTEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTEButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTickRemoverMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTEStone(on root: SCNNode) {
        if root.childNode(withName: "htDTEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTEStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTickRemoverMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDTESoil(on root: SCNNode) {
        if root.childNode(withName: "htDTESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTESoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTickRemoverMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTECloth(on root: SCNNode) {
        if root.childNode(withName: "htDTECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTECloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTickRemoverMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTEBase(on root: SCNNode) {
        if root.childNode(withName: "htDTEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTEBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTickRemoverMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTEShadow(on root: SCNNode) {
        if root.childNode(withName: "htDTEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTEShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTickRemoverMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTickRemoverMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
