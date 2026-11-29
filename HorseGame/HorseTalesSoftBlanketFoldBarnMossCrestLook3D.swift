import SceneKit
import UIKit

/// Soft HT SoftBlanketFoldBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlanketFoldBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHQEBlooms(on: root)
        addHQEStems(on: root)
        addHQELeaves(on: root)
        addHQEBees(on: root)
        addHQEDew(on: root)
        addHQEGrass(on: root)
        addHQEButterfly(on: root)
        addHQEStone(on: root)
        addHQESoil(on: root)
        addHQECloth(on: root)
        addHQEBase(on: root)
        addHQEShadow(on: root)
        polishSoftBlanketFoldBarnMossCrestMaterials(on: root)
    }

    private static func addHQEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHQEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQEBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlanketFoldBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQEStems(on root: SCNNode) {
        if root.childNode(withName: "htHQEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQEStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlanketFoldBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHQELeaves(on root: SCNNode) {
        if root.childNode(withName: "htHQELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQELeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlanketFoldBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHQEBees(on root: SCNNode) {
        if root.childNode(withName: "htHQEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQEBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlanketFoldBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQEDew(on root: SCNNode) {
        if root.childNode(withName: "htHQEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQEDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlanketFoldBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHQEGrass(on root: SCNNode) {
        if root.childNode(withName: "htHQEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQEGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlanketFoldBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHQEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHQEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQEButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlanketFoldBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQEStone(on root: SCNNode) {
        if root.childNode(withName: "htHQEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQEStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlanketFoldBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHQESoil(on root: SCNNode) {
        if root.childNode(withName: "htHQESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQESoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlanketFoldBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQECloth(on root: SCNNode) {
        if root.childNode(withName: "htHQECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQECloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlanketFoldBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQEBase(on root: SCNNode) {
        if root.childNode(withName: "htHQEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQEBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlanketFoldBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQEShadow(on root: SCNNode) {
        if root.childNode(withName: "htHQEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQEShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlanketFoldBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlanketFoldBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
