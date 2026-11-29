import SceneKit
import UIKit

/// Soft HT SoftFlySprayBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlySprayBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFGEBlooms(on: root)
        addFGEStems(on: root)
        addFGELeaves(on: root)
        addFGEBees(on: root)
        addFGEDew(on: root)
        addFGEGrass(on: root)
        addFGEButterfly(on: root)
        addFGEStone(on: root)
        addFGESoil(on: root)
        addFGECloth(on: root)
        addFGEBase(on: root)
        addFGEShadow(on: root)
        polishSoftFlySprayBarnMossCrestMaterials(on: root)
    }

    private static func addFGEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFGEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGEBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlySprayBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGEStems(on root: SCNNode) {
        if root.childNode(withName: "htFGEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGEStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlySprayBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFGELeaves(on root: SCNNode) {
        if root.childNode(withName: "htFGELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGELeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlySprayBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFGEBees(on root: SCNNode) {
        if root.childNode(withName: "htFGEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGEBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlySprayBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGEDew(on root: SCNNode) {
        if root.childNode(withName: "htFGEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGEDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlySprayBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFGEGrass(on root: SCNNode) {
        if root.childNode(withName: "htFGEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGEGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlySprayBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFGEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFGEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGEButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlySprayBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGEStone(on root: SCNNode) {
        if root.childNode(withName: "htFGEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGEStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlySprayBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFGESoil(on root: SCNNode) {
        if root.childNode(withName: "htFGESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGESoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlySprayBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGECloth(on root: SCNNode) {
        if root.childNode(withName: "htFGECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGECloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlySprayBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGEBase(on root: SCNNode) {
        if root.childNode(withName: "htFGEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGEBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlySprayBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGEShadow(on root: SCNNode) {
        if root.childNode(withName: "htFGEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGEShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlySprayBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlySprayBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
